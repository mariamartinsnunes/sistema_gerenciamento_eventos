package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import framework.config.AppConfig;
import framework.dao.DataAccessObject;
import framework.dao.DataBaseConnections;
import java.sql.Statement;

public class EventoDAO extends DataAccessObject <Evento> {

    @Override
    public void insert(Evento t) throws Exception {
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        String dml = "INSERT INTO eventos (titulo, descricao, data_evento, horario, local_evento, vagas, categoria_id, usuario_id) values (?, ?, ?, ?, ?, ?, ?, ?)";
        
        PreparedStatement preparedStatement = connection.prepareStatement(dml);

        preparedStatement.setString( 1, t.getTitulo() );
        preparedStatement.setString( 2, t.getDescricao());
        preparedStatement.setString( 3, t.getDataEvento());
        preparedStatement.setString( 4, t.getHorario());
        preparedStatement.setString( 5, t.getLocalEvento());
        preparedStatement.setInt( 6, t.getVagas());
        preparedStatement.setInt( 7, t.getCategoriaId());
        preparedStatement.setInt( 8, t.getUsuarioId());
        
        if( AppConfig.getInstance().getConfig("settings", "verbose").equals("true") ) {
            System.out.println(preparedStatement);
        }
        
        preparedStatement.execute();
        
        preparedStatement.close();
        DataBaseConnections.getInstance().closeConnection(connection);
        
    }

    @Override
    public void update(Evento t) throws Exception {
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        String dml = "UPDATE eventos SET titulo = ?, descricao = ?, data_evento = ?, horario = ?, local_evento = ?, vagas = ?, categoria_id = ?, usuario_id = ? WHERE id = ?";
        
        PreparedStatement preparedStatement = connection.prepareStatement(dml);
        
        preparedStatement.setString( 1, t.getTitulo() );
        preparedStatement.setString( 2, t.getDescricao() );
        preparedStatement.setString( 3, t.getDataEvento() );
        preparedStatement.setString( 4, t.getHorario() );
        preparedStatement.setString( 5, t.getLocalEvento() );
        preparedStatement.setInt( 6, t.getVagas());
        preparedStatement.setInt( 7, t.getCategoriaId() );
        preparedStatement.setInt( 8, t.getUsuarioId() );
        preparedStatement.setInt( 9, t.getId());
        
        if( AppConfig.getInstance().getConfig("settings", "verbose").equals("true") ) {
            System.out.println(preparedStatement);
        }
        
        preparedStatement.execute();
        
        preparedStatement.close();
        DataBaseConnections.getInstance().closeConnection(connection);
        
    }

    @Override
    public void delete(Evento t) throws Exception {
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        String dml = "DELETE FROM eventos WHERE id = ?";
        
        PreparedStatement preparedStatement = connection.prepareStatement(dml);
        
        preparedStatement.setInt( 1, t.getId() );
        
        if( AppConfig.getInstance().getConfig("settings", "verbose").equals("true") ) {
            System.out.println(preparedStatement);
        }
        
        preparedStatement.execute();
        
        preparedStatement.close();
        DataBaseConnections.getInstance().closeConnection(connection);
        
    }

    @Override
    public Evento getUnique(Object... values) throws Exception {
        
        Evento resultado = null;
        
        String dql = "SELECT * FROM eventos WHERE id = ?";
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        PreparedStatement preparedStatement = connection.prepareStatement(dql);
        
        preparedStatement.setInt( 1, (int) values[0] );
        
        if( AppConfig.getInstance().getConfig("settings", "verbose").equals("true") ) {
            System.out.println(preparedStatement);
        }
        
        ResultSet resultSet = preparedStatement.executeQuery();
        
        if( resultSet.next() ) {
            resultado = new Evento( resultSet.getInt(1) );
                    
            resultado.setTitulo( resultSet.getString(2) );
            resultado.setDescricao( resultSet.getString(3) );
            resultado.setDataEvento( resultSet.getString(4) );
            resultado.setHorario( resultSet.getString(5) );
            resultado.setLocalEvento( resultSet.getString(6) );
            resultado.setVagas( resultSet.getInt(7) );
            resultado.setCategoriaId( resultSet.getInt(8) );
            resultado.setUsuarioId( resultSet.getInt(9) );
        }
        
        resultSet.close();
        preparedStatement.close();
        DataBaseConnections.getInstance().closeConnection(connection);
        
        return resultado;
    }

    @Override
    public ArrayList<Evento> getAll() throws Exception {
        
        ArrayList<Evento> resultado = new ArrayList<>();
        
        String dql = "SELECT * FROM eventos";
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        Statement statement = connection.createStatement();

        ResultSet resultSet = statement.executeQuery(dql);
        
        while( resultSet.next() ) {
            Evento evento = new Evento( resultSet.getInt(1) );
                        
            evento.setTitulo( resultSet.getString(2) );
            evento.setDescricao( resultSet.getString(3) );
            evento.setDataEvento( resultSet.getString(4) );
            evento.setHorario( resultSet.getString(5) );
            evento.setLocalEvento( resultSet.getString(6) );
            evento.setVagas( resultSet.getInt(7) );
            evento.setCategoriaId( resultSet.getInt(8) );
            evento.setUsuarioId( resultSet.getInt(9) );
            
            resultado.add(evento);
        }
        
        resultSet.close();
        statement.close();
        DataBaseConnections.getInstance().closeConnection(connection);
        
        return resultado; 
    }
}