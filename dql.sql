#Écrivez une requête pour récupérer les noms des employés qui sont affectés à plus dun projet, y compris le nombre total de projets pour chaque employé.

SELECT e.nom, COUNT(pe.Num_P) AS Nombre_de_projets
FROM employé e
JOIN projet_des_employés pe ON e.Num_E = pe.Num_E
GROUP BY e.Num_E, e.nom
HAVING COUNT(pe.Num_P) > 1;

#Écrivez une requête pour récupérer la liste des projets gérés par chaque département, y compris le libellé du département et le nom du responsable.

SELECT 
    s.Label AS Departement,
    e.Nom AS Responsable,
    p.Titre AS Projet

FROM Projet p
JOIN departement s ON p.Num_S = s.Num_S
JOIN employé e ON e.Num_S = s.Num_S

ORDER BY s.Label;

#Écrivez une requête pour récupérer les noms des employés travaillant sur le projet "Website Redesign", y compris leurs rôles dans le projet.

SELECT
	e.Nom,
    pe.Role
FROM employé e 
JOIN projet_des_employés pe ON e.Num_E = pe.Num_E
JOIN projet p ON pe.Num_P = p.Num_P
WHERE p.Titre = "Refonte du site web";

#Écrivez une requête pour récupérer le département ayant le plus grand nombre demployés, y compris le libellé du département, le nom du responsable et le nombre total demployés.

SELECT Label AS nom_departement, Nom_du_manager AS responsable, COUNT(e.Num_E) AS nombre_employé 
FROM departement d 
JOIN employé e ON e.Num_S = d.Num_S
GROUP BY d.Num_S, d.Label, d.Nom_du_manager
ORDER BY nombre_employé DESC
LIMIT 1;

#Écrivez une requête pour récupérer les noms et postes des employés percevant un salaire supérieur à 60 000, y compris le nom de leur département.

SELECT Nom AS nom_des_employés, Position_ AS postes, Salaire, Label AS Nom_du_departement
FROM employé e 
JOIN departement d ON e.Num_S = d.Num_S
WHERE Salaire > '60000.00'

#Écrivez une requête pour récupérer le nombre demployés affectés à chaque projet, y compris le titre du projet.

SELECT p.Titre AS titre_du_projet, COUNT(e.Num_E) AS nombre_employé
FROM projet p  
JOIN projet_des_employés pe ON p.Num_P = pe.Num_P
JOIN employé e ON e.Num_E = pe.Num_E
GROUP BY p.Titre;

#Écrivez une requête pour récupérer un résumé des rôles que les employés occupent dans différents projets, y compris le nom de lemployé, le titre du projet et le rôle.

SELECT pe.Role AS Role_employe, e.Nom AS Nom_employe, p.Titre AS Titre_projet
FROM projet_des_employés pe 
JOIN employé e ON e.Num_E = pe.Num_E
JOIN projet p ON p.Num_P = pe.Num_P;

#Écrivez une requête pour récupérer la dépense salariale totale pour chaque département, y compris le libellé du département et le nom du responsable.

SELECT l.Num_S, l.Label AS Libelle_departement, l.Nom_du_manager AS Nom_du_responsable, SUM(e.Salaire) AS Salaire_total_par_departement
FROM employé e 
JOIN departement l ON e.Num_S = l.Num_S
GROUP BY l.Num_S, l.Label, l.Nom_du_manager
ORDER BY Salaire_total_par_departement DESC;