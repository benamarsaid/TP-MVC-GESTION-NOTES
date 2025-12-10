<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="form.beans.*" %>
<%@ page import="java.util.*" %>
<%@ page import="model.sco.*" %>

<%
NoteForm nf;
if (session.getAttribute("nf") == null) {
    nf = new NoteForm();
} else {
    nf = (NoteForm) session.getAttribute("nf");
}

List<Note> lesNotes = nf.getLesNotes(); // Supposons que getLesNotes() retourne List<Note>
Iterator<Note> it = lesNotes.iterator();
float somme = 0;
int compteur = 0;
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des Notes</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            background-color: #f4f4f4;
        }
        form {
            background: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
        input[type="text"] {
            padding: 8px;
            margin: 5px;
            border: 1px solid #ddd;
            border-radius: 3px;
        }
        input[type="submit"] {
            padding: 8px 15px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 3px;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background-color: #0056b3;
        }
        table {
            width: 80%;
            border-collapse: collapse;
            background: white;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        th, td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #007bff;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f2f2f2;
        }
        tr:hover {
            background-color: #e9f7ff;
        }
        .moyenne {
            font-weight: bold;
            background-color: #e7f4e4 !important;
        }
    </style>
</head>
<body>
    <h1>Consultation des Notes</h1>
    
    <form method='post' action='controller'>
        <label for="numIns">Numéro d'Inscription :</label>
        <input type='text' name='numIns' id="numIns" placeholder="Ex: HE1" required>
        <input type='submit' value='Rechercher' name='action'>
    </form>
    
    <% if (lesNotes != null && !lesNotes.isEmpty()) { %>
        <h2>Résultats pour <%= nf.getNumIns() %></h2>
        <table>
            <thead>
                <tr>
                    <th>Matière</th>
                    <th>Note</th>
                </tr>
            </thead>
            <tbody>
                <%
                while (it.hasNext()) {
                    Note n = it.next();
                    somme += n.getNote();
                    compteur++;
                %>
                <tr>
                    <td><%= n.getMatiere() %></td>
                    <td><%= String.format("%.2f", n.getNote()) %></td>
                </tr>
                <%
                }
                %>
            </tbody>
            <tfoot>
                <tr class="moyenne">
                    <td><strong>Moyenne</strong></td>
                    <td><strong><%= String.format("%.2f", compteur > 0 ? somme/compteur : 0) %></strong></td>
                </tr>
            </tfoot>
        </table>
    <% } else if (request.getParameter("numIns") != null && !request.getParameter("numIns").isEmpty()) { %>
        <p style="color: #dc3545; padding: 10px; background: #f8d7da; border-radius: 3px;">
            Aucune note trouvée pour le numéro d'inscription "<%= nf.getNumIns() %>".
        </p>
    <% } %>
    
    <div style="margin-top: 20px; font-size: 0.9em; color: #666;">
        <p>Total des notes : <%= compteur %></p>
        <p>Total des points : <%= String.format("%.2f", somme) %></p>
    </div>
</body>
</html>