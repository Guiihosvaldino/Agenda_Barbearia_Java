package br.com.struts.model;

import org.hibernate.cfg.AnnotationConfiguration;
import org.hibernate.tool.hbm2ddl.SchemaExport;

@SuppressWarnings("deprecation")
public class GeraTabelas {

	
		public static void main(String[] args) {
			AnnotationConfiguration cfg = new AnnotationConfiguration();
			
			cfg.addAnnotatedClass(Agenda.class);
			cfg.addAnnotatedClass(Profissional.class);
			cfg.addAnnotatedClass(Clientes.class);
			cfg.addAnnotatedClass(Servico.class);
			cfg.addAnnotatedClass(Usuario.class);
			
			SchemaExport se = new SchemaExport(cfg);
			se.create(true, true);
		}
}
