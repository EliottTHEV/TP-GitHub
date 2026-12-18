<?xml version="1.0" encoding="UTF-8"?>
<Algo>
    <description texte="" courant="AFFICHER &quot;Bilan : la classe est en dessous de la moyenne.&quot;"/>
    <extension extnom="inactif"/>
    <fonction fctcode="" fctetat="inactif"/>
    <F2 F2para="" F2defaut="" F2lignes="" F2etat="inactif"/>
    <repere repetat="inactif" repcode="-10#10#-10#10#2#2"/>
    <param epaisseurLigne="2" totalBoucles="5000000" epaisseurPoint="2" maxBoucle="500000" nbDecimales="8" arrondiAuto="vrai" totalAffichages="1000"/>
    <item algoitem="FONCTIONS_UTILISEES" code="200#declarationfonctions"/>
    <item algoitem="VARIABLES" code="100#declarationsvariables">
        <item algoitem="N EST_DU_TYPE NOMBRE" code="1#NOMBRE#N"/>
        <item algoitem="i EST_DU_TYPE NOMBRE" code="1#NOMBRE#i"/>
        <item algoitem="note EST_DU_TYPE NOMBRE" code="1#NOMBRE#note"/>
        <item algoitem="somme EST_DU_TYPE NOMBRE" code="1#NOMBRE#somme"/>
        <item algoitem="moyenne EST_DU_TYPE NOMBRE" code="1#NOMBRE#moyenne"/>
        <item algoitem="note_min EST_DU_TYPE NOMBRE" code="1#NOMBRE#note_min"/>
        <item algoitem="note_max EST_DU_TYPE NOMBRE" code="1#NOMBRE#note_max"/>
    </item>
    <item algoitem="DEBUT_ALGORITHME" code="101#debutalgo">
        <item algoitem="AFFICHER &quot;Nombre d'eleves dans la classe :&quot;" code="4#Nombre d'eleves dans la classe :#1"/>
        <item algoitem="LIRE N" code="2#N#pasliste"/>
        <item algoitem="TANT_QUE (N&lt;=0) FAIRE" code="15#N&lt;=0">
            <item algoitem="DEBUT_TANT_QUE" code="16#debuttantque"/>
            <item algoitem="AFFICHER &quot;Erreur : entrer un nombre d'eleves superieur a 0&quot;" code="4#Erreur : entrer un nombre d'eleves superieur a 0#1"/>
            <item algoitem="LIRE N" code="2#N#pasliste"/>
            <item algoitem="FIN_TANT_QUE" code="17#fintantque"/>
        </item>
        <item algoitem="somme PREND_LA_VALEUR 0" code="5#somme#0#pasliste"/>
        <item algoitem="note_min PREND_LA_VALEUR 20" code="5#note_min#20#pasliste"/>
        <item algoitem="note_max PREND_LA_VALEUR 0" code="5#note_max#0#pasliste"/>
        <item algoitem="POUR i ALLANT_DE 1 A N" code="12#i#1#N">
            <item algoitem="DEBUT_POUR" code="13#debutpour"/>
            <item algoitem="AFFICHER &quot;Saisir une note :&quot;" code="4#Saisir une note :#1"/>
            <item algoitem="LIRE note" code="2#note#pasliste"/>
            <item algoitem="TANT_QUE (note &lt; 0 OU note > 20) FAIRE" code="15#note &lt; 0 OU note > 20">
                <item algoitem="DEBUT_TANT_QUE" code="16#debuttantque"/>
                <item algoitem="AFFICHER &quot;Erreur : la note doit etre comprise entre 0 et 20&quot;" code="4#Erreur : la note doit etre comprise entre 0 et 20#1"/>
                <item algoitem="LIRE note" code="2#note#pasliste"/>
                <item algoitem="FIN_TANT_QUE" code="17#fintantque"/>
            </item>
            <item algoitem="SI (note &lt; note_min) ALORS" code="6#note &lt; note_min">
                <item algoitem="DEBUT_SI" code="7#debutsi"/>
                <item algoitem="note_min PREND_LA_VALEUR note" code="5#note_min#note#pasliste"/>
                <item algoitem="FIN_SI" code="8#finsi"/>
            </item>
            <item algoitem="SI (note > note_max) ALORS" code="6#note > note_max">
                <item algoitem="DEBUT_SI" code="7#debutsi"/>
                <item algoitem="note_max PREND_LA_VALEUR note" code="5#note_max#note#pasliste"/>
                <item algoitem="FIN_SI" code="8#finsi"/>
            </item>
            <item algoitem="somme PREND_LA_VALEUR somme + note" code="5#somme#somme + note#pasliste"/>
            <item algoitem="FIN_POUR" code="14#finpour"/>
        </item>
        <item algoitem="moyenne PREND_LA_VALEUR somme/N" code="5#moyenne#somme/N#pasliste"/>
        <item algoitem="AFFICHER &quot;La moyenne de la classe est :&quot;" code="4#La moyenne de la classe est :#0"/>
        <item algoitem="AFFICHER moyenne" code="3#moyenne#0#pasliste"/>
        <item algoitem="AFFICHER &quot;Note minimale :&quot;" code="4#Note minimale :#0"/>
        <item algoitem="AFFICHER note_min" code="3#note_min#0#pasliste"/>
        <item algoitem="AFFICHER &quot;Note maximale :&quot;" code="4#Note maximale :#0"/>
        <item algoitem="AFFICHER note_max" code="3#note_max#0#pasliste"/>
        <item algoitem="SI (moyenne >=10) ALORS" code="6#moyenne >=10">
            <item algoitem="DEBUT_SI" code="7#debutsi"/>
            <item algoitem="AFFICHER &quot;Bilan : la classe est au-dessus de la moyenne.&quot;" code="4#Bilan : la classe est au-dessus de la moyenne.#0"/>
            <item algoitem="FIN_SI" code="8#finsi"/>
            <item algoitem="SINON" code="9#sinon">
                <item algoitem="DEBUT_SINON" code="10#debutsinon"/>
                <item algoitem="AFFICHER &quot;Bilan : la classe est en dessous de la moyenne.&quot;" code="4#Bilan : la classe est en dessous de la moyenne.#0"/>
                <item algoitem="FIN_SINON" code="11#finsinon"/>
            </item>
        </item>
    </item>
    <item algoitem="FIN_ALGORITHME" code="102#finalgo"/>
</Algo>
