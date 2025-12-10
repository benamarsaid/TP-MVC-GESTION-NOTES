package model.sco;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Vector;
import model.sco.Utilitaire;

public class Scolarite {
    public Vector getNotes(String numIns) {
        Vector lesNotes = new Vector();
        Connection conn = Utilitaire.getConnection();
        try {
        	PreparedStatement ps = conn.prepareStatement(
        		    "select * from notes where numIns=?"
        		);
        		ps.setString(1, numIns);

        		ResultSet rs = ps.executeQuery();

        		while (rs.next()) {
        		    Note n = new Note();

        		    n.setIdnote(rs.getInt("id"));
        		    n.setNumInscr(rs.getString("numIns"));
        		    n.setMatiere(rs.getString("matiere"));
        		    n.setNote(rs.getFloat("note"));

        		    lesNotes.add(n);
        		}
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lesNotes;
    }
}