package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import framework.config.AppConfig;
import framework.dao.DataAccessObject;
import framework.dao.DataBaseConnections;
import java.sql.Statement;

public class ParticipanteDAO extends DataAccessObject <Participante> {

    @Override
    public void insert(Participante t) throws Exception {
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        String dml = "INSERT INTO participantes (nome, cpf, email, telefone, evento_id) values (?, ?, ?, ?, ?)";
        
        PreparedStatement preparedStatement = connection.prepareStatement(dml);
        
        preparedStatement.setString( 1, t.getNome());
        preparedStatement.setString( 2, t.getCpf());
        preparedStatement.setString( 3, t.getEmail());
        preparedStatement.setString( 4, t.getTelefone());
        preparedStatement.setInt( 5, t.getEventoId());
        
        if( AppConfig.getInstance().getConfig("settings", "verbose").equals("true") ) {
            System.out.println(preparedStatement);
        }
        
        preparedStatement.execute();
        
        preparedStatement.close();
        DataBaseConnections.getInstance().closeConnection(connection);
        
    }

    @Override
    public void update(Participante t) throws Exception {
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        String dml = "UPDATE participantes SET nome = ?, cpf = ?, email = ?, telefone = ?, evento_id = ? WHERE id = ?";
        
        PreparedStatement preparedStatement = connection.prepareStatement(dml);
        
        preparedStatement.setString( 1, t.getNome() );
        preparedStatement.setString( 2, t.getCpf() );
        preparedStatement.setString( 3, t.getEmail() );
        preparedStatement.setString( 4, t.getTelefone() );
        preparedStatement.setInt( 5, t.getEventoId() );
        preparedStatement.setInt( 6, t.getId());
        
        if( AppConfig.getInstance().getConfig("settings", "verbose").equals("true") ) {
            System.out.println(preparedStatement);
        }
        
        preparedStatement.execute();
        
        preparedStatement.close();
        DataBaseConnections.getInstance().closeConnection(connection);
        
    }

    @Override
    public void delete(Participante t) throws Exception {
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        String dml = "DELETE FROM participantes WHERE id = ?";
        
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
    public Participante getUnique(Object... values) throws Exception {
        
        Participante resultado = null;
        
        String dql = "SELECT * FROM participantes WHERE id = ?";
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        PreparedStatement preparedStatement = connection.prepareStatement(dql);
        
        preparedStatement.setInt( 1,  (int) values[0] );
        
        if( AppConfig.getInstance().getConfig("settings", "verbose").equals("true") ) {
            System.out.println(preparedStatement);
        }
        
        ResultSet resultSet = preparedStatement.executeQuery();
        
        boolean status = resultSet.next();
        
        if( status == true ) {
            resultado = new Participante( (int) resultSet.getObject(1) );
                    
            resultado.setNome((String) resultSet.getObject(2) );
            resultado.setCpf((String) resultSet.getObject(3) );
            resultado.setEmail((String) resultSet.getObject(4) );
            resultado.setTelefone((String) resultSet.getObject(5) );
            resultado.setEventoId((int) resultSet.getObject(6) );
        }
        
        resultSet.close();
        preparedStatement.close();
        DataBaseConnections.getInstance().closeConnection(connection);
        
        return resultado;
        
    }

    @Override
    public ArrayList<Participante> getAll() throws Exception {
        
        ArrayList<Participante> resultado = new ArrayList<>();
        
        String dql = "SELECT * FROM participantes";
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        Statement statement = connection.createStatement();

        ResultSet resultSet = statement.executeQuery(dql);
        
        while( resultSet.next() ) {
            Participante participante = new Participante( (int) resultSet.getObject( 1 ) );
                        
            participante.setNome((String) resultSet.getObject(2) );
            participante.setCpf((String) resultSet.getObject(3) );
            participante.setEmail((String) resultSet.getObject(4) );
            participante.setTelefone((String) resultSet.getObject(5) );
            participante.setEventoId((int) resultSet.getObject(6) );
            
            resultado.add(participante);
        }
        
        resultSet.close();
        statement.close();
        DataBaseConnections.getInstance().closeConnection(connection);
        
        return resultado; 
    }
}