# FLOATING_POINT_ADDER_SUBTRACTOR - Adunare/Scadere în Virgulă Mobilă IEEE 754

## Descriere

Acest proiect conține implementarea adunarii și scaderii în virgulă mobilă pe 32 de biți (IEEE 754 single precision) folosind o arhitectură pipeline cu 5 etape. Proiectul este optimizat pentru performanță maximă prin procesarea în paralel a etapelor și reduce latența comparativ cu implementările secvențiale tradiționale. Mediul de dezvoltare este Xilinx Vivado.

## Conținut:

### Design Principal:
**floating_point_adder_subtractor.v** - Modulul principal

### Module Componente:
**preg_input.v** - Modul de pregătire și separare a intrărilor (semn, exponent, mantisă)  
**comp_exp.v** - Comparator de exponenți pentru determinarea valorii mai mari  
**concatenare_mantise.v** - Concatenare mantise cu biții de gardă și rotunjire  
**alege_exp.v** - Selecție exponent pentru alinierea mantiselor  
**aliniere_mantise.v** - Aliniere mantise pe baza diferenței exponenților  
**adunare_scadere.v** - Unitatea aritmetică pentru operațiile cu mantisele  
**normalizare_mantisa.v** - Normalizarea mantiselor după operații aritmetice  
**ajustare_exp.v** - Ajustare exponent după normalizare  
**preg_output.v** - Modulul de formatare a rezultatului final  
**regN.v** - Registru generic cu lățime parametrizabilă

### Verificare:
**tb_floating_point_adder_subtractor.sv** - Testbench pentru simulare comportamentală cu conversii real-time

## Specificații Tehnice

### Intrări:
- **a[31:0]** – Primul operand în format IEEE 754 single precision
- **b[31:0]** – Al doilea operand în format IEEE 754 single precision  
- **op** – Selectorul operației (0 = adunare, 1 = scădere)
- **CLK** – Semnalul de ceas pentru pipeline
- **clear** – Reset asincron
- **load** – Enable pentru încărcarea datelor

### Ieșiri:
- **result[31:0]** – Rezultatul operației în format IEEE 754 single precision

## Arhitectura Pipeline

### Etapa 0 - Pregătirea Intrărilor:
- Separarea semnului, exponentului și mantisei din operanzii de intrare
- Înregistrarea intrărilor în registrele de pipeline

### Etapa 1 - Compararea Exponenților:
- Compararea exponenților pentru determinarea valorii mai mari
- Concatenarea mantiselor cu biții de gardă pentru precizie extinsă
- Generarea semnalelor de control pentru etapele următoare

### Etapa 2 - Alinierea Mantiselor:
- Alegerea exponentului final pe baza comparației
- Alinierea mantiselor prin deplasarea spre dreapta cu diferența exponenților
- Păstrarea preciziei prin biții de gardă și rotunjire

### Etapa 3 - Operația Aritmetică:
- Execuția operației de adunare sau scădere a mantiselor aliniate
- Gestionarea overflow-ului și underflow-ului
- Calculul mantissei rezultante

### Etapa 4 - Normalizarea și Finalizarea:
- Normalizarea mantiselor pentru format IEEE 754
- Ajustarea exponentului pe baza deplasărilor de normalizare
- Formatarea rezultatului final

## Caracteristici Avansate

- **Pipeline pe 5 etape** pentru throughput maxim
- **Biți de gardă și rotunjire** pentru precizie îmbunătățită
- **Gestionarea cazurilor speciale** (overflow, underflow, zero)
- **Arhitectură modulară** pentru ușurință în debugging și modificări
- **Compatibilitate IEEE 754** pentru interoperabilitate

## Format IEEE 754 Single Precision

```
Bit 31    |  Biți 30-23  |  Biți 22-0
  Semn    |  Exponent    |  Mantisă
```

- **Semn (1 bit)**: 0 = pozitiv, 1 = negativ
- **Exponent (8 biți)**: Exponent cu bias 127 (valoare reală = exponent - 127)
- **Mantisă (23 biți)**: Partea fracționară cu bit implicit 1.mantisă
