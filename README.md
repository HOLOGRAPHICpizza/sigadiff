# S I G A  D I F F
***by Peak 15 Labs***

Find the serial numbers of your unprogrammed devices.
Uses Microsoft PowerShell, built-in to Windows, nothing to install, IT department won't freak out.

Compare an HDT file with a program file, or loop report, barcode worksheet, etc.

Edge example, inside PowerShell:
```
PS /home/lwu> cd ./Downloads/sigadiff/
PS /home/lwu/Downloads/sigadiff> ./sigadiff.ps1 ./examples/edge_hdt.txt ./examples/edge_loop-report.html        

Serial numbers from HDT file NOT in program file / loop report / barcode worksheet:
examples/edge_hdt.txt:223:[S104] D00020 "3950232361" SIGA1 v1.0    SD      (Manufactured: 01/29/2007)
examples/edge_hdt.txt:227:[S119] D00052 "3950178669" SIGA1 v5.0    PS      (Manufactured: 02/05/2007)
examples/edge_hdt.txt:228:[S122] D00053 "3807757665" SIGA1 v5.0    HRS     (Manufactured: 01/30/2007)
examples/edge_hdt.txt:233:[S146] D00131 "5286379574" SIGA1 v7.2    CR      (Manufactured: 01/04/2007)
examples/edge_hdt.txt:237:[S157] D00134 "4839549877" SIGA1 v7.2    CT1     (Manufactured: 02/01/2007)

```

EST4 program file example: `sigadiff.ps1 ./examples/est4_hdt.txt ./examples/est4_project.xml`

EST4 barcode worksheet example: `sigadiff.ps1 ./examples/est4_hdt.txt ./examples/est4_barcode-worksheet.csv`

Works on EST4 program xml files (extracted from the project zip), or any type of loop report or any report that lists serial numbers. Join multiple HDT files together, and/or multiple loop reports together, to search multiple loops at once. Just copy and paste everything into two text files.

Hint: This works in reverse too. It literally just does "Which 10 digit numbers are in file #1 but NOT in file #2?".
Append option `-SerialsOnly` to print only the serial numbers and not the entire line.

Also includes bash-sigadiff.sh for use on Linux.
