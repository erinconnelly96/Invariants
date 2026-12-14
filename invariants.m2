FF=QQ;
R=FF[x_{1,1}..x_{4,2},b_123,b_124,b_234,b_134,d_12,d_13,d_14,d_23,d_24,d_34,d_11,d_22,d_33,d_44,s_11,s_22,s_33,s_44];
x_1=matrix{{x_{1,1},x_{1,2},1}};
x_2=matrix{{x_{2,1},x_{2,2},1}};
x_3=matrix{{x_{3,1},x_{3,2},1}};
x_4=matrix{{x_{4,1},x_{4,2},1}};

-- r_1=det(x_1||x_2)*det(x_3||x_4);
-- r_2=det(x_1*transpose(x_2))*det(x_3*transpose(x_4));
-- r_3=det(x_1*transpose(x_2))*det(x_3||x_4);
-- r_4=det(x_1||x_2)*det(x_3*transpose(x_4));

-- r_5=det(x_1||x_3)*det(x_2||x_4);
-- r_6=det(x_1*transpose(x_3))*det(x_2*transpose(x_4));
-- r_7=det(x_1*transpose(x_3))*det(x_2||x_4);
-- r_8=det(x_1||x_3)*det(x_2*transpose(x_4));

-- r_9=det(x_1||x_4)*det(x_2||x_3);
-- r_10=det(x_1*transpose(x_4))*det(x_2*transpose(x_3));
-- r_11=det(x_1*transpose(x_4))*det(x_2||x_3);
-- r_12=det(x_1||x_4)*det(x_2*transpose(x_3));

B_123=det(x_1||x_2||x_3);
B_124=det(x_1||x_2||x_4);
B_234=det(x_2||x_3||x_4);

B_134=det(x_1||x_3||x_4);

D_12=det(x_1*transpose(x_2));
D_13=det(x_1*transpose(x_3));
D_14=det(x_1*transpose(x_4));
D_23=det(x_2*transpose(x_3));
D_24=det(x_2*transpose(x_4));
D_34=det(x_3*transpose(x_4));
D_11=det(x_1*transpose(x_1));
D_22=det(x_2*transpose(x_2));
D_33=det(x_3*transpose(x_3));
D_44=det(x_4*transpose(x_4));

I=ideal(b_123-B_123,b_124-B_124,b_234-B_234,b_134-B_134,d_12-D_12,d_13-D_13,d_14-D_14,d_23-D_23,d_24-D_24,d_34-D_34,d_11-D_11,d_22-D_22,d_33-D_33,d_44-D_44,d_11-s_11^2,d_22-s_22^2,d_33-s_33^2,d_44-s_44^2);

-- J=ideal(det(matrix{{x_{1,1}^2+x_{1,2}^2,x_{1,1}*x_{1,3},x_{1,2}*x_{1,3},x_{1,3}^2}, {x_{2,1}^2+x_{2,2}^2,x_{2,1}*x_{2,3},x_{2,2}*x_{2,3},x_{2,3}^2}, {x_{3,1}^2+x_{3,2}^2,x_{3,1}*x_{3,3},x_{3,2}*x_{3,3},x_{3,3}^2}, {x_{4,1}^2+x_{4,2}^2,x_{4,1}*x_{4,3},x_{4,2}*x_{4,3},x_{4,3}^2}}));

J=ideal(det(matrix{{x_{1,1}^2+x_{1,2}^2,x_{1,1},x_{1,2},1}, {x_{2,1}^2+x_{2,2}^2,x_{2,1},x_{2,2},1}, {x_{3,1}^2+x_{3,2}^2,x_{3,1},x_{3,2},1}, {x_{4,1}^2+x_{4,2}^2,x_{4,1},x_{4,2},1}}));

K=ideal(b_123,b_124,b_234,b_134,d_12,d_13,d_14,d_23,d_24,d_34,d_11,d_22,d_33,d_44,s_11,s_22,s_33,s_44);

H=intersect(J,K)

H==saturate(H,ideal(B_123))

H==saturate(H,ideal(D_12))

H==saturate(H,ideal(D_11))

Q=R/I;

f=map(Q,R);

K=f(H);

numgens K

--A=ideal(b_123,b_124,b_234,b_134,d_12,d_13,d_14,d_23,d_24,d_34,d_11,d_22,d_33,d_44);

--A=ideal(b_123,b_124,b_234,b_134,d_12,d_13,d_14,d_23,d_24,d_34,d_11,d_22,d_33,d_44,s_11,s_22,s_33,s_44);

--K=saturate(K,A);

primes = decompose K;

-- eliminate(toList(x_{1,1}..x_{4,3}),K)

A=ideal(b_123*s_33*(d_12*d_44-d_14*d_24)-b_124*s_44*(d_12*d_33-d_13*d_23));

I = ideal(b_123,b_124,b_234,b_134,d_11,d_22,d_33,d_44,s_11,s_22,s_33,s_44);


---------------
FF=QQ;
R=FF[x_{1,1}..x_{4,2},b_123,b_124,b_234,b_134,d_12,d_13,d_14,d_23,d_24,d_34,d_11,d_22,d_33,d_44];
x_1=matrix{{x_{1,1},x_{1,2},1}};
x_2=matrix{{x_{2,1},x_{2,2},1}};
x_3=matrix{{x_{3,1},x_{3,2},1}};
x_4=matrix{{x_{4,1},x_{4,2},1}};

-- r_1=det(x_1||x_2)*det(x_3||x_4);
-- r_2=det(x_1*transpose(x_2))*det(x_3*transpose(x_4));
-- r_3=det(x_1*transpose(x_2))*det(x_3||x_4);
-- r_4=det(x_1||x_2)*det(x_3*transpose(x_4));

-- r_5=det(x_1||x_3)*det(x_2||x_4);
-- r_6=det(x_1*transpose(x_3))*det(x_2*transpose(x_4));
-- r_7=det(x_1*transpose(x_3))*det(x_2||x_4);
-- r_8=det(x_1||x_3)*det(x_2*transpose(x_4));

-- r_9=det(x_1||x_4)*det(x_2||x_3);
-- r_10=det(x_1*transpose(x_4))*det(x_2*transpose(x_3));
-- r_11=det(x_1*transpose(x_4))*det(x_2||x_3);
-- r_12=det(x_1||x_4)*det(x_2*transpose(x_3));

B_123=det(x_1||x_2||x_3);
B_124=det(x_1||x_2||x_4);
B_234=det(x_2||x_3||x_4);

B_134=det(x_1||x_3||x_4);

D_12=det(x_1*transpose(x_2));
D_13=det(x_1*transpose(x_3));
D_14=det(x_1*transpose(x_4));
D_23=det(x_2*transpose(x_3));
D_24=det(x_2*transpose(x_4));
D_34=det(x_3*transpose(x_4));
D_11=det(x_1*transpose(x_1));
D_22=det(x_2*transpose(x_2));
D_33=det(x_3*transpose(x_3));
D_44=det(x_4*transpose(x_4));

I=ideal(b_123-B_123,b_124-B_124,b_234-B_234,b_134-B_134,d_12-D_12,d_13-D_13,d_14-D_14,d_23-D_23,d_24-D_24,d_34-D_34,d_11-D_11,d_22-D_22,d_33-D_33,d_44-D_44);

-- J=ideal(det(matrix{{x_{1,1}^2+x_{1,2}^2,x_{1,1}*x_{1,3},x_{1,2}*x_{1,3},x_{1,3}^2}, {x_{2,1}^2+x_{2,2}^2,x_{2,1}*x_{2,3},x_{2,2}*x_{2,3},x_{2,3}^2}, {x_{3,1}^2+x_{3,2}^2,x_{3,1}*x_{3,3},x_{3,2}*x_{3,3},x_{3,3}^2}, {x_{4,1}^2+x_{4,2}^2,x_{4,1}*x_{4,3},x_{4,2}*x_{4,3},x_{4,3}^2}}));

J=ideal(det(matrix{{x_{1,1}^2+x_{1,2}^2,x_{1,1},x_{1,2},1}, {x_{2,1}^2+x_{2,2}^2,x_{2,1},x_{2,2},1}, {x_{3,1}^2+x_{3,2}^2,x_{3,1},x_{3,2},1}, {x_{4,1}^2+x_{4,2}^2,x_{4,1},x_{4,2},1}}));

K=ideal(b_123,b_124,b_234,b_134,d_12,d_13,d_14,d_23,d_24,d_34,d_11,d_22,d_33,d_44);

H=intersect(J,K)

A=ideal(B_123,B_124,B_234,B_134,D_12,D_13,D_14,D_23,D_24,D_34,D_11,D_22,D_33,D_44);

Q=R/I;

f=map(Q,R);

K=f(H);

numgens K

A=ideal(b_123,b_124,b_234,b_134,d_12,d_13,d_14,d_23,d_24,d_34,d_11,d_22,d_33,d_44);

K=saturate(K,A);

primes = decompose K;


--

-- r_1=d_12*d_34;
-- r_2=b_12*b_34;
-- r_3=d_13*d_24;
-- -- r_4=b_13*b_24;
-- -- r_5=d_14*d_23;
-- -- r_6=b_14*b_23;

-- q_1=b_12*d_34;
-- q_2=d_12*b_34;
-- q_3=b_13*d_24;
-- -- q_4=d_13*b_24;
-- -- q_5=b_14*d_23;
-- -- q_6=d_14*b_23;


-- Z=W**(FF[A_1..A_3])**(FF[C_1..C_3]);
-- h=map(W,Z,gens(W)|{r_1,r_2,r_3,q_1,q_2,q_3});

-- K=preimage(h,I);
