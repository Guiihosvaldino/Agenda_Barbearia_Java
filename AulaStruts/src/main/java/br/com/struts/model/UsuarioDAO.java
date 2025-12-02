package br.com.struts.model;

import java.util.List;
import org.hibernate.Query;
import org.hibernate.Session;

public class UsuarioDAO {

    private Session session;

    public UsuarioDAO(Session session) {
        this.session = session;
    }

    public UsuarioDAO(Object session2) {}

    public Usuario validaLogin(String nomeUsuario, String senha) {
        Query query = session.createQuery(
            "FROM Usuario WHERE nomeUsuario = :nome AND senha = :senha"
        );

        query.setParameter("nome", nomeUsuario);
        query.setParameter("senha", senha);

        List<Usuario> lista = query.list();

        if (lista.isEmpty()) {
            return null;
        }

        return lista.get(0);
    }

    public boolean validarUsuario(Usuario usuario) {
        return false;
    }

    // >>> NOVO MÉTODO PARA SALVAR O USUÁRIO <<< 
    public void salvar(Usuario usuario) {
        try {
            session.beginTransaction();
            session.save(usuario);
            session.getTransaction().commit();
        } catch (Exception e) {
            session.getTransaction().rollback();
            throw e;
        }
    }
}
