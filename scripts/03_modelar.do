pwd
cd ".." 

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

local opciones wide b(3) se(3) r2 ar2 nobaselevels label ///
    varlabels(_cons "Constante") ///
    refcat(1.general "Tipo de carga (Base: Frigorizados)" ///
           2.cat_pais "País de destino (Base: Argentina)" ///
           2.cat_transporte "Vía de transporte (Base: Aéreo)", nolabel) ///
    stats(N r2 r2_a F, fmt(%12.0fc %9.3f %9.3f %9.2f) ///
          labels("Observaciones" "R-cuadrado" "R-cuadrado ajustado" "Estadístico F")) ///
    nonumbers mtitles("MCO") nonotes ///
    addnotes("Errores estándar entre paréntesis. * p<0.05, ** p<0.01, *** p<0.001.")
	
esttab m1, `opciones'

esttab m1 using "output/tablas/tabla_m1.tex", replace booktabs `opciones' ///
    substitute(\begin{table}[htbp]\centering "" \end{table} "")	

foreach v in `: colnames e(b)' {
    if "`v'" != "_cons" & !strpos("`v'", "b.") {
        display "`v': " %8.2f (exp(_b[`v'])-1)*100 "%  (" %5.2f exp(_b[`v']) "x)"
    }
}

* Dado que la variable dependiente está expresada en logaritmos naturales (ln kg) y
* las variables explicativas son categóricas, se utiliza un modelo log-nivel. Para
* interpretar los coeficientes se aplica la transformación e^β que muestra cuántas 
* veces más pesa una categoría comparada a su base, se usa cuando los porcentajes son
* muy altos y para que resulte más intuitiva su lectura, y (e^β − 1) × 100, que
* muestra la diferencia porcentual entre ambas, manteniendo constantes las demás variables.

* En cuanto al tipo de carga, tomando como referencia la carga frigorizada, la
* carga general presenta un peso promedio un 85,16 % menor. Respecto al país de
* destino, utilizando Argentina como referencia, China registra un peso
* promedio 5,03 veces mayor, seguido de Brasil (3,34 veces) y México (2,33 veces). En
* cambio, Bolivia, Perú y Ecuador presentan pesos menores. Colombia no muestra
* diferencias estadísticamente significativas. Sobre la vía de transporte, tomando el
* transporte aéreo como referencia, los envíos por courier pesan un 76,19 % menos, 
* mientras que los terrestres y marítimos presentan pesos superiores, con valores 
* 24,2 y 140,05 veces mayores a la base, respectivamente.




