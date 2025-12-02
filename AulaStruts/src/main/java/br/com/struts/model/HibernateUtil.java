package br.com.struts.model;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.AnnotationConfiguration;

@SuppressWarnings("deprecation")
public class HibernateUtil {

	private static SessionFactory factory;

	static {
		AnnotationConfiguration cfg = new AnnotationConfiguration();
		
		cfg.addAnnotatedClass(Agenda.class);
		cfg.addAnnotatedClass(Profissional.class);
		cfg.addAnnotatedClass(Clientes.class);
		cfg.addAnnotatedClass(Servico.class);
		cfg.addAnnotatedClass(Usuario.class);
		
		factory = cfg.buildSessionFactory();
	}

	public Session getSession() {
		return factory.openSession();
	}
}
