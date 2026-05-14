package kr.util;

import java.util.Properties;

import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

public class MailUtil {

	private static final String GMAIL_ID = System.getenv("GMAIL_ID");
	private static final String GMAIL_PASSWORD = System.getenv("GMAIL_APP_PASSWORD");

	public static void sendAuthCode(String toEmail, String authCode) throws Exception {
		
		if (GMAIL_ID == null || GMAIL_PASSWORD == null) {
			throw new IllegalStateException("Gmail 환경변수가 설정되지 않았습니다.");
		}
		
		Properties props = new Properties();

		props.put("mail.smtp.host", "smtp.gmail.com");
		props.put("mail.smtp.port", "587");
		props.put("mail.smtp.auth", "true");
		props.put("mail.smtp.starttls.enable", "true");
		props.put("mail.smtp.ssl.protocols", "TLSv1.2");;

		Session session = Session.getInstance(props, new Authenticator() {
			@Override
			protected PasswordAuthentication getPasswordAuthentication() {
				return new PasswordAuthentication(GMAIL_ID, GMAIL_PASSWORD);
			}
		});

		Message message = new MimeMessage(session);

		message.setFrom(new InternetAddress(GMAIL_ID, "잡아따"));
		message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));

		message.setSubject("[잡아따] 이메일 인증코드 안내");

		String content = "";
		content += "<div style='font-family:Arial, sans-serif; padding:20px;'>";
		content += "<h2>잡아따 이메일 인증</h2>";
		content += "<p>아래 인증코드를 입력해주세요.</p>";
		content += "<div style='font-size:28px; font-weight:bold; color:#3b82f6; margin:20px 0;'>";
		content += authCode;
		content += "</div>";
		content += "<p>본인이 요청하지 않았다면 이 메일을 무시해주세요.</p>";
		content += "</div>";

		message.setContent(content, "text/html; charset=UTF-8");

		Transport.send(message);
	}
}