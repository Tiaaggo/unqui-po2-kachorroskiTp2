!classDefinition: #EmpresasTest category: #'Objetos2-Tp2'!
TestCase subclass: #EmpresasTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Objetos2-Tp2'!

!EmpresasTest methodsFor: 'tests' stamp: 'TK 8/31/2025 15:30:57'!
test001_UnaEmpresaArrancaConUnCuitYUnNombreYSinEmpleados

| empresa |
empresa := Empresa deNombre: 'laSerenisima' yCuit: 00000000000.

Assert that: empresa nombre isEqualTo: 'laSerenisima'.
Assert that: empresa cuit isEqualTo: 00000000000.
Assert that: empresa empleados size isEqualTo: 0.! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 8/31/2025 15:36:14'!
test002_UnaEmpresaNoPuedeTenerUnCuitNegativo

Assert should: [Empresa deNombre: 'laSerenisima' yCuit: -10000000000]
signal: PreconditionFailure 
withDescription: 'el cuit no puede ser negativo'

! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 9/3/2025 00:22:44'!
test003_UnaEmpresaContrataUnEmpleadoDePlantaPermanente

| empresa empleado |
empresa := Empresa deNombre: 'laSerenisima' yCuit: 00000000000.
empleado := EmpleadoPlantaPermanente contratadoDe: 'quilmes' nombre: 'pepe' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 cantHij: 2 fecContra: February/01/2005.
empresa contrata: empleado.

Assert that: empresa nombre isEqualTo: 'laSerenisima'.
Assert that: empresa cuit isEqualTo: 00000000000.
Assert that: empresa empleados size isEqualTo: 1.! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 8/31/2025 16:42:47'!
test004_UnaEmpresaDespideUnEmpleadoDePlantaPermanente

| empresa empleado |
empresa := Empresa deNombre: 'laSerenisima' yCuit: 00000000000.
empleado := EmpleadoPlantaPermanente contratadoDe: 'quilmes' nombre: 'pepe' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 cantHij: 2 fecContra: February/01/2005.
empresa contrata: empleado.
empresa despide: empleado.

Assert that: empresa nombre isEqualTo: 'laSerenisima'.
Assert that: empresa cuit isEqualTo: 00000000000.
Assert that: empresa empleados size isEqualTo: 0.! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 8/31/2025 19:20:52'!
test005_UnaEmpresaContrataUnEmpleadoDePlantaTemporaria

| empresa empleado |
empresa := Empresa deNombre: 'laSerenisima' yCuit: 00000000000.
empleado := EmpleadoPlantaTemporaria contratadoDe: 'solano' nombre: 'pedro' estCiv: 'casado' fecNac: January/01/1990 suelBas: 50000 fecFinDesignacion: January/01/2030 horasExtras: 100.
empresa contrata: empleado.

Assert that: empresa nombre isEqualTo: 'laSerenisima'.
Assert that: empresa cuit isEqualTo: 00000000000.
Assert that: empresa empleados size isEqualTo: 1.! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 8/31/2025 19:21:05'!
test006_UnaEmpresaDespideUnEmpleadoDePlantaTemporaria

| empresa empleado |
empresa := Empresa deNombre: 'laSerenisima' yCuit: 00000000000.
empleado := EmpleadoPlantaTemporaria contratadoDe: 'solano' nombre: 'pedro' estCiv: 'casado' fecNac: January/01/1990 suelBas: 50000 fecFinDesignacion: January/01/2030 horasExtras: 100.
empresa contrata: empleado.
empresa despide: empleado.

Assert that: empresa nombre isEqualTo: 'laSerenisima'.
Assert that: empresa cuit isEqualTo: 00000000000.
Assert that: empresa empleados size isEqualTo: 0.! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 8/31/2025 19:21:13'!
test007_UnEmpleadoDiceSuEdad

| otroEmpleado empleado |
empleado := EmpleadoPlantaPermanente contratadoDe: 'quilmes' nombre: 'pepe' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 cantHij: 2 fecContra: February/01/2005.
otroEmpleado := EmpleadoPlantaTemporaria contratadoDe: 'solano' nombre: 'pedro' estCiv: 'casado' fecNac: January/01/1990 suelBas: 50000 fecFinDesignacion: January/01/2030 horasExtras: 100.

Assert that: empleado edad isEqualTo: 43.
Assert that: otroEmpleado edad isEqualTo: 35

! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 9/2/2025 23:27:35'!
test008_UnEmpleadoDePlantaPermanentEDiceSuSueldoBruto

| empleado |
empleado := EmpleadoPlantaPermanente contratadoDe: 'quilmes' nombre: 'pepe' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 cantHij: 2 fecContra: February/01/2005.

Assert that: empleado sueldoBruto isEqualTo: 101300

! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 8/31/2025 19:21:34'!
test009_UnEmpleadoDePlantaTemporariaDiceSuSueldoBruto

| empleado |
empleado := EmpleadoPlantaTemporaria contratadoDe: 'solano' nombre: 'pedro' estCiv: 'casado' fecNac: January/01/1990 suelBas: 50000 fecFinDesignacion: January/01/2030 horasExtras: 100.

Assert that: empleado sueldoBruto isEqualTo: 54000

! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 9/2/2025 23:29:13'!
test010_UnEmpleadoDePlantaPermanentEDiceSusRetenciones

| empleado |
empleado := EmpleadoPlantaPermanente contratadoDe: 'quilmes' nombre: 'pepe' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 cantHij: 2 fecContra: February/01/2005.

Assert that: empleado retenciones isEqualTo: 25365

! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 9/2/2025 23:22:41'!
test011_UnEmpleadoDePlantaTemporariaDiceSusRetenciones

| empleado |
empleado := EmpleadoPlantaTemporaria contratadoDe: 'solano' nombre: 'pedro' estCiv: 'casado' fecNac: January/01/1970 suelBas: 50000 fecFinDesignacion: January/01/2030 horasExtras: 100.

Assert that: empleado retenciones isEqualTo: 11350

! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 9/2/2025 23:29:24'!
test012_UnEmpleadoDePlantaPermanentEDiceSuSueldoNeto

| empleado |
empleado := EmpleadoPlantaPermanente contratadoDe: 'quilmes' nombre: 'pepe' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 cantHij: 2 fecContra: February/01/2005.

Assert that: empleado sueldoNeto isEqualTo: 75935

! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 9/2/2025 23:30:41'!
test013_UnEmpleadoDePlantaTemporariaDiceSuSueldoNeto

| empleado |
empleado := EmpleadoPlantaTemporaria contratadoDe: 'solano' nombre: 'pedro' estCiv: 'casado' fecNac: January/01/1970 suelBas: 50000 fecFinDesignacion: January/01/2030 horasExtras: 100.

Assert that: empleado sueldoNeto isEqualTo: 42650

! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 9/3/2025 00:29:09'!
test014_LaEmpresaCalculaElTotalDeSueldosNetosAPagar

| empresa empleado otroEmpleado tercerEmpleado |
empresa := Empresa deNombre: 'laSerenisima' yCuit: 00000000000.
empleado := EmpleadoPlantaTemporaria contratadoDe: 'solano' nombre: 'pedro' estCiv: 'casado' fecNac: January/01/1970 suelBas: 50000 fecFinDesignacion: January/01/2030 horasExtras: 100.

otroEmpleado := EmpleadoPlantaPermanente contratadoDe: 'quilmes' nombre: 'tano' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 cantHij: 2 fecContra: February/01/2005.

tercerEmpleado := EmpleadoPlantaPermanente contratadoDe: 'varela' nombre: 'alfonso' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 cantHij: 2 fecContra: February/01/2005.

empresa contrata: empleado.
empresa contrata: otroEmpleado.
empresa contrata: tercerEmpleado.

Assert that: empresa totalDeSueldosNetos isEqualTo: 194520

! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 9/3/2025 00:29:32'!
test015_LaEmpresaCalculaElTotalDeSueldosBrutosAPagar

| empresa empleado otroEmpleado tercerEmpleado |
empresa := Empresa deNombre: 'laSerenisima' yCuit: 00000000000.
empleado := EmpleadoPlantaPermanente contratadoDe: 'solano' nombre: 'pepe' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 cantHij: 2 fecContra: February/01/2005.

otroEmpleado := EmpleadoPlantaPermanente contratadoDe: 'quilmes' nombre: 'tano' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 cantHij: 2 fecContra: February/01/2005.

tercerEmpleado := EmpleadoPlantaPermanente contratadoDe: 'varela' nombre: 'alfonso' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 cantHij: 2 fecContra: February/01/2005.

empresa contrata: empleado.
empresa contrata: otroEmpleado.
empresa contrata: tercerEmpleado.

Assert that: empresa totalDeSueldosBrutos isEqualTo: 303900

! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 9/3/2025 00:30:31'!
test016_LaEmpresaCalculaElTotalDeRetencionesDeSusEmpleados

| empresa empleado otroEmpleado tercerEmpleado |
empresa := Empresa deNombre: 'laSerenisima' yCuit: 00000000000.
empleado := EmpleadoPlantaPermanente contratadoDe: 'solano' nombre: 'pepe' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 cantHij: 2 fecContra: February/01/2005.

otroEmpleado := EmpleadoPlantaPermanente contratadoDe: 'quilmes' nombre: 'tano' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 cantHij: 2 fecContra: February/01/2005.

tercerEmpleado := EmpleadoPlantaPermanente contratadoDe: 'varela' nombre: 'alfonso' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 cantHij: 2 fecContra: February/01/2005.

empresa contrata: empleado.
empresa contrata: otroEmpleado.
empresa contrata: tercerEmpleado.

Assert that: empresa totalDeRetenciones isEqualTo: 76095

! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 9/3/2025 00:53:14'!
test017_LaEmpresaLiquidaLosSueldosDeSusEmpleados

| empresa empleado otroEmpleado tercerEmpleado |
empresa := Empresa deNombre: 'laSerenisima' yCuit: 00000000000.
empleado := EmpleadoPlantaPermanente contratadoDe: 'solano' nombre: 'pepe' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 cantHij: 2 fecContra: February/01/2005.

otroEmpleado := EmpleadoPlantaPermanente contratadoDe: 'quilmes' nombre: 'tano' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 cantHij: 2 fecContra: February/01/2005.

tercerEmpleado := EmpleadoPlantaPermanente contratadoDe: 'varela' nombre: 'alfonso' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 cantHij: 2 fecContra: February/01/2005.

empresa contrata: empleado.
empresa contrata: otroEmpleado.
empresa contrata: tercerEmpleado.
empresa liquidarSueldos.

Assert that: empresa recibos size isEqualTo: 3

! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 9/4/2025 00:07:17'!
test018_UnaEmpresaContrataUnEmpleadoContratado

| empresa empleado |
empresa := Empresa deNombre: 'laSerenisima' yCuit: 00000000000.
empleado := EmpleadoContratado contratadoDe: 'quilmes' nombre: 'pepe' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 nroDeContrato: 2 medioDePago: 'mercadoPago'.
empresa contrata: empleado.

Assert that: empresa nombre isEqualTo: 'laSerenisima'.
Assert that: empresa cuit isEqualTo: 00000000000.
Assert that: empresa empleados size isEqualTo: 1.! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 9/4/2025 00:10:56'!
test019_UnaEmpresaDespideUnEmpleadoContratado

| empresa empleado |
empresa := Empresa deNombre: 'laSerenisima' yCuit: 00000000000.
empleado := EmpleadoContratado contratadoDe: 'quilmes' nombre: 'pepe' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 nroDeContrato: 2 medioDePago: 'mercadoPago'.
empresa contrata: empleado.
empresa despide: empleado.

Assert that: empresa empleados size isEqualTo: 0.! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 9/4/2025 00:12:38'!
test020_UnEmpleadoContratadoDiceSuSueldoBruto

| empresa empleado |
empresa := Empresa deNombre: 'laSerenisima' yCuit: 00000000000.
empleado := EmpleadoContratado contratadoDe: 'quilmes' nombre: 'pepe' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 nroDeContrato: 2 medioDePago: 'mercadoPago'.
empresa contrata: empleado.

Assert that: empleado sueldoBruto isEqualTo: empleado sueldoBasico! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 9/4/2025 00:19:01'!
test021_UnEmpleadoContratadoDiceSuSueldoNeto

| empresa empleado |
empresa := Empresa deNombre: 'laSerenisima' yCuit: 00000000000.
empleado := EmpleadoContratado contratadoDe: 'quilmes' nombre: 'pepe' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 nroDeContrato: 2 medioDePago: 'mercadoPago'.
empresa contrata: empleado.

Assert that: empleado sueldoNeto isEqualTo: (empleado sueldoBasico - 50)! !

!EmpresasTest methodsFor: 'tests' stamp: 'TK 9/4/2025 00:19:52'!
test022_LaEmpresaLiquidaLosSueldosDeSusEmpleadosConEmpleadoContratado

| empresa empleado otroEmpleado tercerEmpleado |
empresa := Empresa deNombre: 'laSerenisima' yCuit: 00000000000.
empleado := EmpleadoContratado contratadoDe: 'quilmes' nombre: 'pepe' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 nroDeContrato: 2 medioDePago: 'mercadoPago'.

otroEmpleado := EmpleadoPlantaPermanente contratadoDe: 'quilmes' nombre: 'tano' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 cantHij: 2 fecContra: February/01/2005.

tercerEmpleado := EmpleadoPlantaPermanente contratadoDe: 'varela' nombre: 'alfonso' estCiv: 'soltero' fecNac: July/09/1982 suelBas: 100000 cantHij: 2 fecContra: February/01/2005.

empresa contrata: empleado.
empresa contrata: otroEmpleado.
empresa contrata: tercerEmpleado.
empresa liquidarSueldos.

Assert that: empresa recibos size isEqualTo: 3

! !


!classDefinition: #Empleado category: #'Objetos2-Tp2'!
Object subclass: #Empleado
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Objetos2-Tp2'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Empleado class' category: #'Objetos2-Tp2'!
Empleado class
	instanceVariableNames: 'estadoCivil fecNac nombre sueldoBasico direccion'!

!Empleado class methodsFor: 'as yet unclassified' stamp: 'TK 9/3/2025 00:44:34'!
direccion

		^ direccion! !

!Empleado class methodsFor: 'as yet unclassified' stamp: 'TK 8/31/2025 16:45:54'!
edad
	
		^ (self fecNac distanceTo: FixedGregorianDate today) / day // 365! !

!Empleado class methodsFor: 'as yet unclassified' stamp: 'TK 8/31/2025 19:23:09'!
estadoCivil
	
	^estadoCivil! !

!Empleado class methodsFor: 'as yet unclassified' stamp: 'TK 8/31/2025 16:09:18'!
fecNac
	
	^fecNac! !

!Empleado class methodsFor: 'as yet unclassified' stamp: 'TK 9/2/2025 23:31:07'!
montoAporteJubilatorio

	self subclassResponsibility! !

!Empleado class methodsFor: 'as yet unclassified' stamp: 'TK 9/2/2025 23:31:00'!
montoObraSocial

	self subclassResponsibility! !

!Empleado class methodsFor: 'as yet unclassified' stamp: 'TK 9/2/2025 23:46:11'!
nombre

		^ nombre! !

!Empleado class methodsFor: 'as yet unclassified' stamp: 'TK 9/4/2025 00:14:56'!
retenciones

	self subclassResponsibility! !

!Empleado class methodsFor: 'as yet unclassified' stamp: 'TK 8/31/2025 19:24:01'!
sueldoBasico
	
	^sueldoBasico! !

!Empleado class methodsFor: 'as yet unclassified' stamp: 'TK 8/31/2025 19:24:10'!
sueldoBruto

	self subclassResponsibility! !

!Empleado class methodsFor: 'as yet unclassified' stamp: 'TK 9/2/2025 23:31:43'!
sueldoNeto
	
		^ self sueldoBruto - (self retenciones)! !


!classDefinition: #EmpleadoContratado category: #'Objetos2-Tp2'!
Empleado subclass: #EmpleadoContratado
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Objetos2-Tp2'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'EmpleadoContratado class' category: #'Objetos2-Tp2'!
EmpleadoContratado class
	instanceVariableNames: 'numeroDeContrato fecNac nombre direccion estadoCivil sueldoBasico medioDePago'!

!EmpleadoContratado class methodsFor: 'as yet unclassified' stamp: 'TK 9/4/2025 00:10:01'!
contratadoDe: unaDireccion nombre: unNombre estCiv: unEstadoCivil fecNac: unaFecha suelBas: unaCantidad nroDeContrato: otraCantidad medioDePago: unMedioDePago

		direccion := unaDireccion.
		nombre := unNombre.
		estadoCivil := unEstadoCivil.
		fecNac := unaFecha.
		sueldoBasico := unaCantidad.
		numeroDeContrato := otraCantidad.
		medioDePago := unMedioDePago.
	! !

!EmpleadoContratado class methodsFor: 'as yet unclassified' stamp: 'TK 9/4/2025 00:21:21'!
desgloceDeHaberes
	
		^ 'sueldoBasico = ', (self sueldoBasico asString), 
		    'gastosAdministrativosContractuales = 50'! !

!EmpleadoContratado class methodsFor: 'as yet unclassified' stamp: 'TK 9/4/2025 00:15:03'!
retenciones
	
		^ 50! !

!EmpleadoContratado class methodsFor: 'as yet unclassified' stamp: 'TK 9/4/2025 00:13:47'!
sueldoBruto

		^ self sueldoBasico! !


!classDefinition: #EmpleadoPlantaPermanente category: #'Objetos2-Tp2'!
Empleado subclass: #EmpleadoPlantaPermanente
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Objetos2-Tp2'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'EmpleadoPlantaPermanente class' category: #'Objetos2-Tp2'!
EmpleadoPlantaPermanente class
	instanceVariableNames: 'obraSocial retenciones fechaContratacion cantidadHijos aporteJubilatorio'!

!EmpleadoPlantaPermanente class methodsFor: 'initialization' stamp: 'TK 9/3/2025 00:21:09'!
contratadoDe: unaDireccion nombre: unNombre estCiv: unEstadoCivil fecNac: unaFecha suelBas: unaCantidad cantHij: otraCantidad fecContra: otraFecha

		direccion := unaDireccion.
		nombre := unNombre.
		estadoCivil := unEstadoCivil.
		fecNac := unaFecha.
		sueldoBasico := unaCantidad.
		cantidadHijos := otraCantidad.
		fechaContratacion := otraFecha.
		
		
		
		

		
	! !


!EmpleadoPlantaPermanente class methodsFor: 'as yet unclassified' stamp: 'TK 8/31/2025 19:11:36'!
antiguedad
	
		^ (self fechaContratacion distanceTo: FixedGregorianDate today) / day // 365! !

!EmpleadoPlantaPermanente class methodsFor: 'as yet unclassified' stamp: 'TK 9/3/2025 23:37:04'!
asignacionPorConyuge
	
		^ (self estadoCivil = 'casado' | self estadoCivil = 'en pareja') ifTrue: [100] ifFalse: [0]! !

!EmpleadoPlantaPermanente class methodsFor: 'as yet unclassified' stamp: 'TK 9/3/2025 23:36:02'!
asignacionPorHijo
	
		^ 150 * self cantidadDeHijos ! !

!EmpleadoPlantaPermanente class methodsFor: 'as yet unclassified' stamp: 'TK 8/31/2025 19:08:49'!
cantidadDeHijos
	
		^ cantidadHijos ! !

!EmpleadoPlantaPermanente class methodsFor: 'as yet unclassified' stamp: 'TK 9/3/2025 23:39:19'!
desgloceDeHaberes
	
	^    'sueldoBasico = ', (self sueldoBasico asString)    ,
		'asignacionPorHijo = ', (self asignacionPorHijo asString)    , 
		'asignacionPorConyuge = ', (self asignacionPorConyuge asString)    , 
		'antiguedad = ', (self montoPorAntiguedad asString)    , 
		'montoObraSocial = ', (self montoObraSocial asString)    , 
	       'aporteJubilatorio = ', (self montoAporteJubilatorio asString).! !

!EmpleadoPlantaPermanente class methodsFor: 'as yet unclassified' stamp: 'TK 8/31/2025 19:11:43'!
fechaContratacion
	
	^fechaContratacion! !

!EmpleadoPlantaPermanente class methodsFor: 'as yet unclassified' stamp: 'TK 9/2/2025 23:13:13'!
montoAporteJubilatorio
	
	^ self sueldoBruto * 15 / 100
		! !

!EmpleadoPlantaPermanente class methodsFor: 'as yet unclassified' stamp: 'TK 9/2/2025 23:20:13'!
montoObraSocial
	
		^ (self sueldoBruto * 10 / 100) + (20 * self cantidadDeHijos)! !

!EmpleadoPlantaPermanente class methodsFor: 'as yet unclassified' stamp: 'TK 9/3/2025 23:37:23'!
montoPorAntiguedad
	
		^ 50 * self antiguedad ! !

!EmpleadoPlantaPermanente class methodsFor: 'as yet unclassified' stamp: 'TK 9/4/2025 00:14:46'!
retenciones
	
		^ Retenciones montoPara: self! !

!EmpleadoPlantaPermanente class methodsFor: 'as yet unclassified' stamp: 'TK 8/31/2025 19:14:42'!
sueldoBruto
	
		^ self sueldoBasico +  (SalarioFamiliar salarioPara: self)! !


!classDefinition: #EmpleadoPlantaTemporaria category: #'Objetos2-Tp2'!
Empleado subclass: #EmpleadoPlantaTemporaria
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Objetos2-Tp2'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'EmpleadoPlantaTemporaria class' category: #'Objetos2-Tp2'!
EmpleadoPlantaTemporaria class
	instanceVariableNames: 'horasExtras fechaFinDesignacion'!

!EmpleadoPlantaTemporaria class methodsFor: 'initialization' stamp: 'TK 8/31/2025 16:07:48'!
contratadoDe: unaDireccion nombre: unNombre estCiv: unEstadoCivil fecNac: unaFecha suelBas: unaCantidad fecFinDesignacion: otraFecha horasExtras: otraCantidad

		direccion := unaDireccion.
		nombre := unNombre.
		estadoCivil := unEstadoCivil.
		fecNac := unaFecha.
		sueldoBasico := unaCantidad.
		fechaFinDesignacion := otraFecha.
		horasExtras := otraCantidad.
	! !


!EmpleadoPlantaTemporaria class methodsFor: 'as yet unclassified' stamp: 'TK 8/31/2025 19:22:23'!
horasExtras
	
	^horasExtras! !

!EmpleadoPlantaTemporaria class methodsFor: 'as yet unclassified' stamp: 'TK 9/2/2025 23:18:52'!
montoAporteJubilatorio
	
		^ (self sueldoBruto * 10 / 100) + (self horasExtras * 5)! !

!EmpleadoPlantaTemporaria class methodsFor: 'as yet unclassified' stamp: 'TK 9/2/2025 23:21:43'!
montoObraSocial
	
		^ (self sueldoBruto * 10 / 100) + (self edad > 50 ifTrue: [50] ifFalse: [0])! !

!EmpleadoPlantaTemporaria class methodsFor: 'as yet unclassified' stamp: 'TK 9/4/2025 00:14:46'!
retenciones
	
		^ Retenciones montoPara: self! !

!EmpleadoPlantaTemporaria class methodsFor: 'as yet unclassified' stamp: 'TK 8/31/2025 19:22:08'!
sueldoBruto
	
		^ self sueldoBasico + (40 * self horasExtras)! !


!classDefinition: #Empresa category: #'Objetos2-Tp2'!
Object subclass: #Empresa
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Objetos2-Tp2'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Empresa class' category: #'Objetos2-Tp2'!
Empresa class
	instanceVariableNames: 'empleados nombre cuit recibos'!

!Empresa class methodsFor: 'as yet unclassified' stamp: 'TK 9/3/2025 00:22:59'!
contrata: unEmpleado 
	
		self empleados add: unEmpleado! !

!Empresa class methodsFor: 'as yet unclassified' stamp: 'TK 8/31/2025 15:33:10'!
cuit
	
	^cuit! !

!Empresa class methodsFor: 'as yet unclassified' stamp: 'TK 9/3/2025 00:39:16'!
deNombre: unNombre yCuit: unCuit

		self require: unCuit positive otherwiseReport: 'el cuit no puede ser negativo'.

		nombre := unNombre.
		cuit := unCuit.
		empleados := OrderedCollection new.
		recibos := OrderedCollection new.
	! !

!Empresa class methodsFor: 'as yet unclassified' stamp: 'TK 8/31/2025 15:51:27'!
despide: unEmpleado 
	
		self empleados remove: unEmpleado! !

!Empresa class methodsFor: 'as yet unclassified' stamp: 'TK 8/31/2025 15:33:25'!
empleados
	
	^ empleados! !

!Empresa class methodsFor: 'as yet unclassified' stamp: 'TK 9/3/2025 23:58:12'!
liquidarSueldos
	
		(self empleados do: [:X | ReciboDeHaberes reciboParaEmpleado: X enEmpresa: self]) ! !

!Empresa class methodsFor: 'as yet unclassified' stamp: 'TK 8/31/2025 15:33:04'!
nombre
	
	^nombre! !

!Empresa class methodsFor: 'as yet unclassified' stamp: 'TK 9/3/2025 00:46:25'!
recibos

	^recibos! !

!Empresa class methodsFor: 'as yet unclassified' stamp: 'TK 9/3/2025 00:30:57'!
totalDeRetenciones
	
		^ self empleados sum: [:X | X retenciones]! !

!Empresa class methodsFor: 'as yet unclassified' stamp: 'TK 9/3/2025 00:26:33'!
totalDeSueldosBrutos
	
		^ self empleados sum: [:X | X sueldoBruto]! !

!Empresa class methodsFor: 'as yet unclassified' stamp: 'TK 9/3/2025 00:24:46'!
totalDeSueldosNetos
	
		^ self empleados sum: [:X | X sueldoNeto]! !


!classDefinition: #ReciboDeHaberes category: #'Objetos2-Tp2'!
Object subclass: #ReciboDeHaberes
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Objetos2-Tp2'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'ReciboDeHaberes class' category: #'Objetos2-Tp2'!
ReciboDeHaberes class
	instanceVariableNames: 'sueldoNeto fechaEmision nombreEmpleado direccion sueldoBruto desgloceDeHaberes'!

!ReciboDeHaberes class methodsFor: 'as yet unclassified' stamp: 'TK 9/3/2025 23:59:28'!
reciboParaEmpleado: unEmpleado enEmpresa: unaEmpresa
	
			nombreEmpleado := unEmpleado nombre.
			direccion := unEmpleado direccion.
			fechaEmision := FixedGregorianDate today.
			sueldoBruto := unEmpleado sueldoBruto.
			sueldoNeto := unEmpleado sueldoNeto.
			desgloceDeHaberes := unEmpleado desgloceDeHaberes.
			
			unaEmpresa recibos add: self! !


!classDefinition: #Retenciones category: #'Objetos2-Tp2'!
Object subclass: #Retenciones
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Objetos2-Tp2'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Retenciones class' category: #'Objetos2-Tp2'!
Retenciones class
	instanceVariableNames: 'aporteJubilatorio obraSocial'!

!Retenciones class methodsFor: 'as yet unclassified' stamp: 'TK 9/2/2025 23:20:13'!
montoPara: unEmpleado
		
		aporteJubilatorio := unEmpleado montoAporteJubilatorio.
		obraSocial := unEmpleado montoObraSocial.
		
		^ aporteJubilatorio + obraSocial! !


!classDefinition: #SalarioFamiliar category: #'Objetos2-Tp2'!
Object subclass: #SalarioFamiliar
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Objetos2-Tp2'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'SalarioFamiliar class' category: #'Objetos2-Tp2'!
SalarioFamiliar class
	instanceVariableNames: ''!

!SalarioFamiliar class methodsFor: 'initialization' stamp: 'TK 9/2/2025 23:27:27'!
salarioPara: unEmpleado
	
	^ (150 * unEmpleado cantidadDeHijos) + (50 * unEmpleado antiguedad) + ((unEmpleado estadoCivil = 'casado') | (unEmpleado estadoCivil ='en pareja') ifTrue: [50] ifFalse: [0])! !
