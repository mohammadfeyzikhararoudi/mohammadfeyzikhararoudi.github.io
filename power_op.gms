sets
J /C1*C7/
I /B1*B3/
U /D1*D10/;

Parameters
B(I)
/B1 0.5
B2 0.6
B3 3/

D(U)
/D1 1.26
D2 1.26
D3 2.50
D4 2.50
D5 1.30
D6 1.30
D7 1.40
D8 2.85
D9 .90
D10 .85/


C(J)

/C1 10
C2 20
C3 14
C4 15/;


Table
A(I,J)
    C1  C2  C3  C4  C5   C6   C7
B1   1  1   0   0  -10   5    5
B2   0  0   1   0   5   -15   10
B3   0  0   0   1   5    10  -15 ;

Table
G(U,J)
     C1 C2  C3  C4  C5   C6   C7
D1   0  0   0   0   5   -5    0
D2   0  0   0   0  -5    5    0
D3   0  0   0   0   5    0   -5
D4   0  0   0   0  -5    0    5
D5   0  0   0   0   0    10  -10
D6   0  0   0   0   0   -10   10
D7   1  0   0   0   0    0    0
D8   0  1   0   0   0    0    0
D9   0  0   1   0   0    0    0
D10  0  0   0   1   0    0    0 ;

variable
COST
positive variable
X(J);

Equations
Objective
Y(I)
V(U);

Objective..   Cost=e=sum(J,C(J)*X(J));
Y(I)..        sum(J,A(I,J)*X(J))=e=B(I);
V(U)..        sum(J,G(U,J)*X(J))=l=D(U);


model plan /all/;
solve plan using lp minimizing Cost;

display X.l, X.m;













