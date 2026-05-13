Algoritmo Control_Acceso_PIN
	
	Definir token_secreto, pin_ingresado Como Cadena
	Definir intentos_maximos, intentos_actuales Como Entero
	Definir acceso_concedido Como Logico
	
	token_secreto <- "2026" 
	intentos_maximos <- 6
	intentos_actuales <- 0
	acceso_concedido <- Falso 
	
	Escribir "verificacion de pin"
	
	Mientras intentos_actuales < intentos_maximos Y acceso_concedido = Falso Hacer
		Escribir " "
		Escribir "Intento actual: ", (intentos_actuales + 1), " de ", intentos_maximos
		Escribir "Ingrese su PIN de 4 digitos:"
		Leer pin_ingresado
		
		Si Longitud(pin_ingresado) <> 4 Entonces
			Escribir "ERROR: El PIN debe tener exactamente 4 digitos"
		Sino
			Si pin_ingresado = token_secreto Entonces
				acceso_concedido <- Verdadero
				Escribir "VALIDANDO..."
			Sino
				intentos_actuales <- intentos_actuales + 1
				Escribir "PIN INCORRECTO"
				
				Si intentos_actuales < intentos_maximos Entonces
					Escribir "ingrese el pin correcto"
				SiNo
					Escribir ""
					Escribir "haz alcanzado el numero de intentos permitido"
					Escribir "sistema bloqueado"
				FinSi
			Fin Si
		Fin Si
	Fin Mientras
	
	Si acceso_concedido = Verdadero Entonces
		Escribir "ACCESO CONCEDIDO"
		Escribir "bienvenido al sistema"
	SiNo
		Escribir "SISTEMA FUERA DE SERVICIO"
		Escribir "consultar con soporte tecnico"
	Fin Si
	
FinAlgoritmo