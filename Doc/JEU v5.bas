SCREEN 12

'------------------------------- DECALARATION  VARIABLES / CONSTANTES ------------------------------

CONST PI = 3.141592654

DIM SHARED X_pacman!, Y_pacman!
DIM SHARED direction$

DIM SHARED table_de_jeu(19, 19) AS INTEGER
DIM SHARED fraise(113) AS INTEGER
DIM SHARED pacman_H_op(800) AS INTEGER
DIM SHARED pacman_H_cl(800) AS INTEGER
DIM SHARED pacman_B_op(800) AS INTEGER
DIM SHARED pacman_B_cl(800) AS INTEGER
DIM SHARED pacman_D_op(800) AS INTEGER
DIM SHARED pacman_D_cl(800) AS INTEGER
DIM SHARED pacman_G_op(800) AS INTEGER
DIM SHARED pacman_G_cl(800) AS INTEGER


'-------------------------------- INITIALISATION  VARIABLES (position initiale) -----------------------------
X_pacman = 105
Y_pacman = 25
direction$ = CHR$(0) + CHR$(75) ' vers la gauche


' ------------------------------ DECLARATION FONCTIONS ET PROCEDURES ----------------------------
DECLARE FUNCTION se_deplacer_OK% (depl$)
DECLARE SUB afficher_bord_et_mur()
DECLARE SUB afficher_fraise()
DECLARE SUB deplacer_pacman(t$)
DECLARE SUB modifier_fraise_dans_table_de_jeu()


' ------------------------------------- LECTURE DATA ------------------------------------
'----------FRAISE --------------------
FOR i = 1 TO 15
    FOR j = 1 TO 15
        READ couleur_fraise
        PSET (j, i), couleur_fraise
    NEXT j
NEXT i
GET (1, 1)-(15, 15), fraise()
CLS


' -------- TABLE DE JEU --------------
FOR j = 0 TO 18
    FOR i = 0 TO 18
        READ table_de_jeu(i, j)
    NEXT i
NEXT


'---- pacman H op -------------
CIRCLE (200, 200), 20, 14, 2 * PI / 3, PI / 3
LINE (200, 200)-(189, 183), 14
LINE (200, 200)-(211, 183), 14
CIRCLE (189, 199), 4, 14
CIRCLE (189, 199), 2, 4
CIRCLE (189, 198), 0.2, 15
PAINT (200, 205), 14
GET (180, 180)-(220, 220), pacman_H_op()
CLS


'----pacman H cl-------------
CIRCLE (200, 200), 20, 14, 5 * PI / 9, 4 * PI / 9
LINE (200, 200)-(196, 180), 14
LINE (200, 200)-(204, 180), 14
CIRCLE (189, 201), 4, 14
CIRCLE (189, 201), 2, 12
CIRCLE (189, 202), 0.2, 15
PAINT (200, 205), 14
GET (180, 180)-(220, 220), pacman_H_cl()
CLS


'----pacman B op-------------
CIRCLE (200, 200), 20, 14, 5 * PI / 3, 4 * PI / 3
LINE (200, 200)-(189, 217), 14
LINE (200, 200)-(211, 217), 14
CIRCLE (189, 201), 4, 14
CIRCLE (189, 201), 2, 4
CIRCLE (189, 202), 0.2, 15
PAINT (200, 199), 14
GET (180, 180)-(220, 220), pacman_B_op()
CLS


'----pacman B cl-------------
CIRCLE (200, 200), 20, 14, 14 * PI / 9, 13 * PI / 9
LINE (200, 200)-(196, 220), 14
LINE (200, 200)-(204, 220), 14
CIRCLE (189, 199), 4, 14
CIRCLE (189, 199), 2, 12
CIRCLE (189, 198), 0.2, 15
PAINT (200, 199), 14
GET (180, 180)-(220, 220), pacman_B_cl()
CLS

'----pacman D op-------------
CIRCLE (100, 100), 20, 14, -PI / 6, -11 * PI / 6
CIRCLE (100, 89), 4, 14 ', , , 3 / 4
CIRCLE (100, 89), 2, 12
CIRCLE (101, 89), 0.2, 15
PAINT (99, 99), 14
GET (80, 80)-(120, 120), pacman_D_op()
CLS

'----pacman D cl-------------
CIRCLE (100, 100), 20, 14, -PI / 36, -71 * PI / 36
CIRCLE (99, 89), 4, 14 ', , , 3 / 4
CIRCLE (99, 89), 2, 12
CIRCLE (99, 89), 0.2, 15
PAINT (99, 99), 14
GET (80, 80)-(120, 120), pacman_D_cl()
CLS

'----pacman G op-------------
CIRCLE (100, 100), 20, 14, -7 * PI / 6, -5 * PI / 6
CIRCLE (98, 89), 4, 14
CIRCLE (98, 89), 2, 4
CIRCLE (97, 89), 0.2, 15
PAINT (101, 101), 14
GET (80, 80)-(120, 120), pacman_G_op()
CLS

'----pacman G cl-------------
CIRCLE (100, 100), 20, 14, -37 * PI / 36, -35 * PI / 36
CIRCLE (99, 89), 4, 14
CIRCLE (99, 89), 2, 4
CIRCLE (99, 89), 0.2, 15
PAINT (101, 101), 14
GET (80, 80)-(120, 120), pacman_G_cl()
CLS



' ------------------------ PROGRAMME  PRINCIPAL (JEU) --------------------------------------
DO
    CLS
    afficher_bord_et_mur

    afficher_fraise

    a$ = INKEY$
    IF (a$ <> direction$ AND a$ <> "") THEN direction$ = a$

    deplacer_pacman (direction$)

    modifier_fraise_dans_table_de_jeu

LOOP




' ---------------------------- DEFINITION FONCTION ET PROC ---------------------------------------

'*********************************************
FUNCTION se_deplacer_OK% (depl$)
A! = (X_pacman - 80) / 25
B! = (Y_pacman) / 25


SELECT CASE depl$
    CASE "B"
        IF (table_de_jeu(A, B + 1) <> 1) THEN se_deplacer_OK = 1 ELSE se_deplacer_OK = 0
    CASE "G"
        IF (table_de_jeu(A - 1, B) <> 1) THEN se_deplacer_OK = 1 ELSE se_deplacer_OK = 0
    CASE "H"
        IF (table_de_jeu(A, B - 1) <> 1) THEN se_deplacer_OK = 1 ELSE se_deplacer_OK = 0
    CASE "D"
        IF (table_de_jeu(A + 1, B) <> 1) THEN se_deplacer_OK = 1 ELSE se_deplacer_OK = 0
END SELECT

END FUNCTION
'*********************************************
SUB afficher_bord_et_mur ()

'-- BORDURE -------
LINE (100, 20)-(550, 470), , B

'-- MUR VERTICAL ------
LINE (300, 20)-(300, 70)
LINE (450, 20)-(450, 70)
LINE (150, 70)-(150, 120)
LINE (350, 70)-(350, 120)
LINE (400, 70)-(400, 170)
LINE (150, 170)-(150, 270)
LINE (200, 170)-(200, 220)
LINE (500, 170)-(500, 270)
LINE (250, 220)-(250, 270)
LINE (450, 220)-(450, 270)
LINE (200, 270)-(200, 320)
LINE (350, 270)-(350, 370)
LINE (150, 370)-(150, 420)
LINE (300, 370)-(300, 470)
LINE (350, 420)-(350, 470)

'-- MUR HORIZONTAL ------
LINE (200, 70)-(350, 70)
LINE (450, 70)-(500, 70)
LINE (150, 120)-(300, 120)
LINE (400, 120)-(450, 120)
LINE (500, 120)-(550, 120)
LINE (200, 170)-(500, 170)
LINE (100, 220)-(150, 220)
LINE (300, 220)-(450, 220)
LINE (250, 270)-(300, 270)
LINE (350, 270)-(400, 270)
LINE (100, 320)-(150, 320)
LINE (200, 320)-(500, 320)
LINE (100, 370)-(250, 370)
LINE (400, 370)-(550, 370)
LINE (200, 420)-(300, 420)
LINE (400, 420)-(500, 420)

END SUB
'*********************************************
SUB afficher_fraise ()

FOR y = 0 TO 18
    FOR x = 0 TO 18
        IF (table_de_jeu(x, y) = 9) THEN PUT (25 * x + 92, 25 * y + 12), fraise()
    NEXT x
NEXT y

END SUB
'*********************************************
SUB deplacer_pacman (t$)

SELECT CASE t$

    CASE CHR$(0) + CHR$(77) '               touche DROITE
        IF (se_deplacer_OK("D") = 1) THEN X_pacman = X_pacman + 25

        PUT (X_pacman, Y_pacman), pacman_D_op(),
        _DELAY 0.09
        PUT (X_pacman, Y_pacman), pacman_D_op(),

        PUT (X_pacman, Y_pacman), pacman_D_cl(),
        _DELAY 0.1
        PUT (X_pacman, Y_pacman), pacman_D_cl(),

    CASE CHR$(0) + CHR$(80) '               touche BAS
        IF (se_deplacer_OK("B") = 1) THEN Y_pacman = Y_pacman + 25

        PUT (X_pacman, Y_pacman), pacman_B_op()
        _DELAY 0.09
        PUT (X_pacman, Y_pacman), pacman_B_op()

        PUT (X_pacman, Y_pacman), pacman_B_cl()
        _DELAY 0.1
        PUT (X_pacman, Y_pacman), pacman_B_cl()


    CASE CHR$(0) + CHR$(75) '               touche GAUCHE
        IF (se_deplacer_OK("G") = 1) THEN X_pacman = X_pacman - 25

        PUT (X_pacman, Y_pacman), pacman_G_op()
        _DELAY 0.09
        PUT (X_pacman, Y_pacman), pacman_G_op()

        PUT (X_pacman, Y_pacman), pacman_G_cl()
        _DELAY 0.1
        PUT (X_pacman, Y_pacman), pacman_G_cl()


    CASE CHR$(0) + CHR$(72) '               touche HAUT
        IF (se_deplacer_OK("H") = 1) THEN Y_pacman = Y_pacman - 25

        PUT (X_pacman, Y_pacman), pacman_H_op()
        _DELAY 0.09
        PUT (X_pacman, Y_pacman), pacman_H_op()

        PUT (X_pacman, Y_pacman), pacman_H_cl()
        _DELAY 0.1
        PUT (X_pacman, Y_pacman), pacman_H_cl()

END SELECT

END SUB
'*********************************************
SUB modifier_fraise_dans_table_de_jeu ()

table_de_jeu((X_pacman - 80) / 25, (Y_pacman / 25)) = 0

END SUB


' --------------------------------------- DATA --------------------------------------------------------------------

'------------ FRAISE -----------------------------------------------
DATA 00,00,00,00,00,00,00,10,00,10,10,00,00,00,00
DATA 00,00,00,00,00,00,00,10,10,10,10,10,00,00,00
DATA 00,00,00,00,00,00,00,10,10,10,00,00,00,00,00
DATA 00,00,00,12,12,12,00,10,00,12,12,12,00,00,00
DATA 00,00,12,12,12,12,12,10,12,12,12,12,12,00,00
DATA 00,12,12,12,12,12,12,12,12,12,12,12,12,12,00
DATA 00,12,12,12,12,12,12,12,12,12,12,12,12,12,00
DATA 00,12,12,12,12,12,12,12,12,12,12,12,12,12,00
DATA 00,12,12,12,12,12,12,12,12,12,12,12,12,12,00
DATA 00,12,12,12,12,12,12,12,12,12,12,12,12,12,00
DATA 00,00,12,12,12,12,12,12,12,12,12,12,12,00,00
DATA 00,00,12,12,12,12,12,12,12,12,12,12,12,00,00
DATA 00,00,00,12,12,12,12,12,12,12,12,12,00,00,00
DATA 00,00,00,00,12,12,12,12,12,12,12,00,00,00,00
DATA 00,00,00,00,00,00,12,12,12,00,00,00,00,00,00

' --------- TABLE DE JEU -----------------------------
DATA 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
DATA 1,9,0,9,0,9,0,9,1,9,0,9,0,9,1,9,0,9,1
DATA 1,0,1,0,1,1,1,1,1,1,1,0,1,0,1,1,1,0,1
DATA 1,9,1,9,0,9,0,9,0,9,1,9,1,9,0,9,0,9,1
DATA 1,0,1,1,1,1,1,1,1,0,1,0,1,1,1,0,1,1,1
DATA 1,9,0,9,0,9,0,9,0,9,0,9,1,9,0,9,0,9,1
DATA 1,0,1,0,1,1,1,1,1,1,1,1,1,1,1,1,1,0,1
DATA 1,9,1,9,1,9,0,9,0,9,0,9,0,9,0,9,1,9,1
DATA 1,1,1,0,1,0,1,0,1,1,1,1,1,1,1,0,1,0,1
DATA 1,9,1,9,0,9,1,9,0,9,0,9,0,9,1,9,1,9,1
DATA 1,0,1,0,1,0,1,1,1,0,1,1,1,0,1,0,1,0,1
DATA 1,9,0,9,1,9,0,9,0,9,1,9,0,9,0,9,0,9,1
DATA 1,1,1,0,1,1,1,1,1,1,1,1,1,1,1,1,1,0,1
DATA 1,9,0,9,0,9,0,9,0,9,1,9,0,9,0,9,0,9,1
DATA 1,1,1,1,1,1,1,0,1,0,1,0,1,1,1,1,1,1,1
DATA 1,9,1,9,0,9,0,9,1,9,0,9,0,9,0,9,0,9,1
DATA 1,0,1,0,1,1,1,1,1,0,1,0,1,1,1,1,1,0,1
DATA 1,9,0,9,0,9,0,9,1,9,1,9,0,9,0,9,0,9,1
DATA 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1

