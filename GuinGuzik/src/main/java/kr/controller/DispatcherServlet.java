package kr.controller;

import java.io.FileInputStream;
import java.io.IOException;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Properties;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class DispatcherServlet extends HttpServlet {
	private static final long serialVersionUID = 4068304416616773907L;

	private Map<String, Action> commandMap = new HashMap<String, Action>();
	private String view_path;

	@Override
	public void init(ServletConfig config) throws ServletException {
		String propsPath = config.getInitParameter("propertiesPath");
		view_path = config.getInitParameter("viewPath");

		String[] propsArray = propsPath.split(",");
		if (propsArray == null) {
			propsArray = (String[]) Arrays.asList(propsPath).toArray();
		}

		Properties pr = new Properties();
		for (String props : propsArray) {
			FileInputStream fis = null;
			try {
				String path = config.getServletContext().getRealPath(props);
				fis = new FileInputStream(path);
				pr.load(fis);
			} catch (IOException e) {
				throw new ServletException(e);
			} finally {
				if (fis != null) try { fis.close(); } catch (IOException ex) {}
			}
		}

		Iterator<?> keyIter = pr.keySet().iterator();
		while (keyIter.hasNext()) {
			String command = (String) keyIter.next();
			String className = pr.getProperty(command);
			try {
				Class<?> commandClass = Class.forName(className);
				Object commandInstance = commandClass.getDeclaredConstructor().newInstance();
				commandMap.put(command, (Action) commandInstance);
			} catch (Exception e) {
				throw new ServletException(e);
			}
		}
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		requestPro(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		requestPro(request, response);
	}

	private void requestPro(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String view = null;
		String command = request.getRequestURI();
		System.out.println("[DispatcherServlet] Request URL : " + command);

		if (command.indexOf(request.getContextPath()) == 0) {
			command = command.substring(request.getContextPath().length());
		}

		Action com = commandMap.get(command);

		try {
			if (com == null) {
				throw new ServletException("No mapping for " + command);
			}
			System.out.println("[DispatcherServlet] Processing : " + com);
			view = com.execute(request, response);
			System.out.println("[DispatcherServlet] View : " + view);

		} catch (Exception e) {
			throw new ServletException(e);
		}

		// ── view가 null이면 이미 response에 직접 썼으므로 포워딩 없이 종료
		if (view == null) {
			System.out.println("[DispatcherServlet] Direct response (no forward)");
			return;
		}

		// ── "ajax:"로 시작하면 포워딩 없이 종료 (JSON 직접 응답)
		if (view.startsWith("ajax:")) {
			System.out.println("[DispatcherServlet] Ajax response - no forward");
			return;
		}

		// ── "redirect:"로 시작하면 리다이렉트
		if (view.startsWith("redirect:")) {
			view = view.substring("redirect:".length());
			response.sendRedirect(request.getContextPath() + view);
			System.out.println("[DispatcherServlet] Redirect : " + request.getContextPath() + view);
			System.out.println("---------------------------------------------------");
			return;
		}
		
		// ── 일반 forward
		String path = (view_path == null ? "" : view_path) + view;
		RequestDispatcher dispatcher = request.getRequestDispatcher(path);
		dispatcher.forward(request, response);
		System.out.println("[DispatcherServlet] Forward : " + path);
		System.out.println("---------------------------------------------------");
	}
}
