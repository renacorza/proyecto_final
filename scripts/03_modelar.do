pwd
cd "C:\Users\rato2\OneDrive\Documentos\Programación\proyecto_final"

use "data/processed/exportaciones_limpio.dta", clear

generate ln_peso = ln(peso_bruto_kg)
label var ln_peso "Logaritmo natural del peso bruto (kg)"

generate general = tipo_carga == "General"
label define carga 0 "Frigorizados" 1 "General"
label values general carga

encode transporte, gen(cat_transporte)
encode pais_destino, gen(cat_pais)

regress ln_peso i.general i.cat_pais i.cat_transporte
estimates store m1  

cap mkdir "output"
cap mkdir "output/tablas"

esttab m1 using "output/tablas/tabla_m1.tex", replace ///
    booktabs wide ///
    b(3) se(3) r2 ar2 ///
    nobaselevels ///
    label ///
    varlabels(_cons "Constante") ///
    refcat(1.general "Tipo de carga (Base: Frigorizados)" ///
           2.cat_pais "País de destino (Base: Argentina)" ///
           2.cat_transporte "Vía de transporte (Base: Aéreo)", nolabel) ///
    stats(N r2 r2_a F, fmt(%12.0fc %9.3f %9.3f %9.2f) ///
          labels("Observaciones" "R-cuadrado" "R-cuadrado ajustado" "Estadístico F")) ///
    title("Determinantes del peso bruto de las exportaciones (ln kg)") ///
    nonumbers mtitles("MCO") ///
    nonotes ///
    addnotes("Errores estándar entre paréntesis. * p<0.05, ** p<0.01, *** p<0.001.") ///
	substitute(\begin{table}[htbp] \begin{table}[H]\footnotesize)


