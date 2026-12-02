set -e
set -x

rex -dp_comm_string 1,r2d2,35283 -V -m -pd -I# -tech /eda/pdks/GPDK045/qrc/rcworst -map p2elayermapfile -wee p2elayermapfile -N NET -e2 -Ply np_rpoly_0conn -er np_rmetal2_0conn,metal2_conn.den:np_rmetal1_0conn,metal1_conn.den -rP res.mod -mp mprexaFXqOoa np_rmetal1_0conn::metal1_conn_cut - rcont_0poly,1,T rcont_0pdiff_metal1_0conn_pdiff_0conn,1,t rcont_0ndiff_metal1_0conn_ndiff_0conn,1,t rVia1,1,x - L1T0,1,I

rex -dp_comm_string 2,r2d2,35283 -V -m -pd -I# -tech /eda/pdks/GPDK045/qrc/rcworst -map p2elayermapfile -wee p2elayermapfile -N NET -e2 -Ply np_rpoly_0conn -er np_rmetal2_0conn,metal2_conn.den:np_rmetal1_0conn,metal1_conn.den -rP res.mod -mp mprexa056Rhd np_rpoly_0conn::poly_conn_cut - _0pmos1v_mgvia,1,z _0nmos1v_mgvia,1,z rcont_0poly,1,x

rex -dp_comm_string 3,r2d2,35283 -V -m -pd -I# -tech /eda/pdks/GPDK045/qrc/rcworst -map p2elayermapfile -wee p2elayermapfile -N NET -e2 -Ply np_rpoly_0conn -er np_rmetal2_0conn,metal2_conn.den:np_rmetal1_0conn,metal1_conn.den -rP res.mod -mp mprexat1SHaG np_rmetal2_0conn::metal2_conn_cut - rVia1,1,T

rexmerge -V -N NET -n mprexa056Rhd,mprexaFXqOoa,mprexat1SHaG -b np_rpoly_0conn::Rnp_rpoly_0conn.dev2,np_rmetal1_0conn::Rnp_rmetal1_0conn.dev2,np_rmetal2_0conn::Rnp_rmetal2_0conn.dev2 -l ,L1T0, np_rpoly_0conn.res,np_rmetal1_0conn.res,np_rmetal2_0conn.res

