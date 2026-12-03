package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import framework.log.ExceptionLogTrack;
import model.*;

public class FrontController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String task = req.getParameter("task");

        try {
            if (task == null) {
                doDefault(req, resp);
                return;
            }

            switch (task) {
                case "login": doDefault(req, resp); break;
                
                case "logout": doGetLogout(req, resp); break;
                
                case "usuario": doGetUsuario(req, resp); break;
                
                case "categoria": doGetCategoria(req, resp); break;
                
                case "evento": doGetEvento(req, resp); break;
                
                case "participante": doGetParticipante(req, resp); break;
                
                default: doDefault(req, resp);
            }

        } catch (Exception ex) {
            ExceptionLogTrack.getInstance().addLog(ex);
            throw new ServletException(ex);
        }
    }

    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String task = req.getParameter("task");

        try {
            if (task == null) {
                doDefault(req, resp);
                return;
            }

            switch (task) {
                case "login": doPostLogin(req, resp); break;
                
                case "usuario": doPostUsuario(req, resp); break;
                
                case "categoria": doPostCategoria(req, resp); break;
                
                case "evento": doPostEvento(req, resp); break;
                
                case "participante": doPostParticipante(req, resp); break;
                
                default: doDefault(req, resp);
            }

        } catch (Exception ex) {
            ExceptionLogTrack.getInstance().addLog(ex);
            throw new ServletException(ex);
        }
    }

    
    private void doDefault(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/home/login.jsp").forward(req, resp);
    }

   
    private void doPostLogin(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        
        String email = req.getParameter("email");
        String senha = req.getParameter("senha");
        
        UsuarioDAO dao = new UsuarioDAO();
        Usuario us = null;
        
        for (Usuario u : dao.getAll()) {
            if (u.getEmail().equalsIgnoreCase(email)) {
                us = u;
                break;
            }
        }
        
        Cookie cookieEmail = new Cookie("email", email != null ? email : "");
        cookieEmail.setMaxAge(60 * 60 * 24);
        resp.addCookie(cookieEmail);
        
        if (us != null) {
            Usuario usTry = new Usuario(us.getId());
            usTry.setSenha(senha);
            
            if (us.getSenha().equals(usTry.getSenha())) {
                HttpSession sessao = req.getSession(false);
                if (sessao != null) {
                    sessao.invalidate();
                }
                
                sessao = req.getSession(true);
                sessao.setMaxInactiveInterval(60 * 30);
                sessao.setAttribute("usuario_sessao", us);
                
                req.getRequestDispatcher("/home/app/menu.jsp").forward(req, resp);
                return;
            }
        }
        
        req.setAttribute("msg", "E-mail e/ou senha incorreto(s)!");
        req.getRequestDispatcher("/home/login.jsp").forward(req, resp);
    }
    
    
    private void doGetLogout(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        HttpSession sessao = req.getSession(false);
        if (sessao != null) {
            sessao.removeAttribute("usuario_sessao");
            sessao.invalidate();
        }
        req.getRequestDispatcher("/home/login.jsp").forward(req, resp);
    }
    


    private void doGetUsuario(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String action = req.getParameter("action");

        if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            Usuario us = new Usuario(id);
            UsuarioDAO dao = new UsuarioDAO();
            dao.delete(us);
        }

        req.getRequestDispatcher("/home/app/adm/usuario.jsp").forward(req, resp);
    }

    private void doPostUsuario(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String action = req.getParameter("action"); 

        int id = 0;
        if (req.getParameter("id") != null && !req.getParameter("id").isBlank()) {
            id = Integer.parseInt(req.getParameter("id"));
        }

        String nome = req.getParameter("nome");
        String email = req.getParameter("email");
        String senha = req.getParameter("senha");
        String perfil = req.getParameter("perfil");
        if (perfil == null || perfil.isBlank()) {
            perfil = "Organiador";
        }

        Usuario us = new Usuario(id);
        us.setNome(nome);
        us.setEmail(email);
        us.setPerfil(perfil);

        if (senha != null && senha.length() == 128) {
            us.setSenhaHash(senha); 
        } else {
            us.setSenha(senha); 
        }

        UsuarioDAO dao = new UsuarioDAO();

        if ("new".equals(action)) {
            dao.insert(us);
        } else if ("update".equals(action)) {
            dao.update(us);
        }

        req.getRequestDispatcher("/home/app/adm/usuario.jsp").forward(req, resp);
    }


    
    private void doGetCategoria(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String action = req.getParameter("action");

        if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            Categoria cat = new Categoria(id);
            CategoriaDAO dao = new CategoriaDAO();
            dao.delete(cat);
        }

        req.getRequestDispatcher("/home/app/adm/categoria.jsp").forward(req, resp);
    }
    

    private void doPostCategoria(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String action = req.getParameter("action");

        int id = 0;
        if (req.getParameter("id") != null && !req.getParameter("id").isBlank()) {
            id = Integer.parseInt(req.getParameter("id"));
        }

        String nome = req.getParameter("nome");
        String descricao = req.getParameter("descricao");
        if (descricao != null && descricao.isBlank()) {
            descricao = null;
        }

        Categoria cat = new Categoria(id);
        cat.setNome(nome);
        cat.setDescricao(descricao);

        CategoriaDAO dao = new CategoriaDAO();

        if ("new".equals(action)) {
            dao.insert(cat);
        } else if ("update".equals(action)) {
            dao.update(cat);
        }

        req.getRequestDispatcher("/home/app/adm/categoria.jsp").forward(req, resp);
    }


    
    private void doGetEvento(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String action = req.getParameter("action");

        if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            Evento ev = new Evento(id);
            EventoDAO dao = new EventoDAO();
            dao.delete(ev);
        }

        req.getRequestDispatcher("/home/app/evento.jsp").forward(req, resp);
    }

    private void doPostEvento(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String action = req.getParameter("action");

        int id = 0;
        if (req.getParameter("id") != null && !req.getParameter("id").isBlank()) {
            id = Integer.parseInt(req.getParameter("id"));
        }

        String titulo = req.getParameter("titulo");
        String descricao = req.getParameter("descricao");
        if (descricao != null && descricao.isBlank()) {
            descricao = null;
        }
        String dataEvento = req.getParameter("data_evento");
        String horario = req.getParameter("horario");
        String localEvento = req.getParameter("local_evento");
        int vagas = Integer.parseInt(req.getParameter("vagas"));
        int categoriaId = Integer.parseInt(req.getParameter("categoria_id"));

        
        HttpSession sessao = req.getSession(false);
        Usuario usuarioLogado = (sessao != null) ? (Usuario) sessao.getAttribute("usuario_sessao") : null;
        int usuarioId = (usuarioLogado != null) ? usuarioLogado.getId() : Integer.parseInt(req.getParameter("usuario_id"));

        Evento ev = new Evento(id);
        ev.setTitulo(titulo);
        ev.setDescricao(descricao);
        ev.setDataEvento(dataEvento);
        ev.setHorario(horario);
        ev.setLocalEvento(localEvento);
        ev.setVagas(vagas);
        ev.setCategoriaId(categoriaId);
        ev.setUsuarioId(usuarioId);

        EventoDAO dao = new EventoDAO();

        if ("new".equals(action)) {
            dao.insert(ev);
        } else if ("update".equals(action)) {
            dao.update(ev);
        }

        req.getRequestDispatcher("/home/app/evento.jsp").forward(req, resp);
    }


    
    private void doGetParticipante(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String action = req.getParameter("action");

        if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            Participante p = new Participante(id);
            ParticipanteDAO dao = new ParticipanteDAO();
            dao.delete(p);
        }

        req.getRequestDispatcher("/home/app/participante.jsp").forward(req, resp);
    }

    private void doPostParticipante(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String action = req.getParameter("action");

        int id = 0;
        if (req.getParameter("id") != null && !req.getParameter("id").isBlank()) {
            id = Integer.parseInt(req.getParameter("id"));
        }

        String nome = req.getParameter("nome");
        String cpf = req.getParameter("cpf");
        String email = req.getParameter("email");
        String telefone = req.getParameter("telefone");
        if (telefone != null && telefone.isBlank()) {
            telefone = null;
        }
        int eventoId = Integer.parseInt(req.getParameter("evento_id"));

        Participante p = new Participante(id);
        p.setNome(nome);
        p.setCpf(cpf);
        p.setEmail(email);
        p.setTelefone(telefone);
        p.setEventoId(eventoId);

        ParticipanteDAO dao = new ParticipanteDAO();

        if ("new".equals(action)) {
            dao.insert(p);
        } else if ("update".equals(action)) {
            dao.update(p);
        }

        req.getRequestDispatcher("/home/app/participante.jsp").forward(req, resp);
    }
}