import psycopg2 # para conectar python con postgresql
from tabulate import tabulate # para mostrar correctamenbte los resultados de las consultas

# datos de conexion a la base de datos en Render
DB_CONFIG = {
    'host': 'dpg-d4rk2363jp1c7392krn0-a.virginia-postgres.render.com',
    'port': '5432',
    'database': 'proyecto_final_bd',
    'user': 'proyecto_final_bd_user',
    'password': '46BnA1fLqhLJf38nQKXLQdc6IGyOjfIu'
}

def conectar_bd():
    try:
        conexion = psycopg2.connect(**DB_CONFIG) # ** convierte diccionario en parametros
        print("Te has conectado a la base de datos\n")
        return conexion
    except Exception as e:
        print(f"Error al conectar: {e}")
        return None

def ejecutar_consulta(conexion, consulta):
    try:
        cursor = conexion.cursor() # cursor me permite ejecutar comandos sql en mi bd
        cursor.execute(consulta)
        columnas = [desc[0] for desc in cursor.description] # lista con los nombres de las columnas
        resultados = cursor.fetchall()
        cursor.close()
        return columnas, resultados
    except Exception as e:
        print(f"Error en la consulta: {e}")
        return None, None

def consulta_1(conexion):
    print("\nTodos los pokemones intercambiados por un entrenador y la informacion de cada intercambio")
    id_entrenador = input("Ingrese el ID del entrenador: ")
    
    consulta = f"""
    SELECT i.ID_Intercambio, i.Fecha, i.Motivo,
           p.Nombre AS Pokemon, e_origen.Nombre AS Origen, e_destino.Nombre AS Destino
    FROM Intercambio i
    JOIN Pokemon p ON i.ID_Pokemon = p.ID_Pokemon
    JOIN Entrenador e_origen ON i.ID_Entrenador_Origen = e_origen.ID_Entrenador
    JOIN Entrenador e_destino ON i.ID_Entrenador_Destino = e_destino.ID_Entrenador
    WHERE i.ID_Entrenador_Origen = {id_entrenador} OR i.ID_Entrenador_Destino = {id_entrenador};
    """
    
    columnas, resultados = ejecutar_consulta(conexion, consulta)
    if resultados:
        print(f"\n{tabulate(resultados, headers=columnas, tablefmt='grid')}\n")
    else:
        print("No se encontraron resultados\n")

def consulta_2(conexion):
    print("\nMostrar los pokemones con objetos equipados de un entrenador")
    id_entrenador = input("Ingrese el ID del entrenador: ")
    
    consulta = f"""
    SELECT e.Nombre AS Entrenador, p.Nombre AS Pokemon, o.Nombre AS Objeto
    FROM Equipo eq
    JOIN Entrenador e ON eq.ID_Entrenador = e.ID_Entrenador
    JOIN Pokemon p ON eq.ID_Pokemon = p.ID_Pokemon
    JOIN Posee po ON p.ID_Pokemon = po.ID_Pokemon
    JOIN Objeto o ON po.ID_Objeto = o.ID_Objeto
    WHERE eq.ID_Entrenador = {id_entrenador} AND eq.EquipoActivo = TRUE;
    """
    
    columnas, resultados = ejecutar_consulta(conexion, consulta)
    if resultados:
        print(f"\n{tabulate(resultados, headers=columnas, tablefmt='grid')}\n")
    else:
        print("No se encontraron resultados\n")

def consulta_3(conexion):
    print("\nPokemones que han sido atendidos en un centro pokemon con la informacion de su entrenador en un rango de fecha")
    id_centro = input("Ingrese el ID del Centro Pokemon: ")
    fecha_inicio = input("Fecha inicio (YYYY-MM-DD): ")
    fecha_fin = input("Fecha fin (YYYY-MM-DD): ")
    
    consulta = f"""
    SELECT cp.Nombre AS Centro, p.Nombre AS Pokemon, e.Nombre AS Entrenador, 
           de.Fecha_Inicio, de.Resultado
    FROM DejaEncina de
    JOIN Pokemon p ON de.ID_Pokemon = p.ID_Pokemon
    JOIN Entrenador e ON p.ID_Criador = e.ID_Entrenador
    JOIN CentroPokemon cp ON de.ID_Centro = cp.ID_CentroPokemon
    JOIN EnfermeraJoy ej ON cp.ID_CentroPokemon = ej.ID_CentroPokemon
    WHERE cp.ID_CentroPokemon = {id_centro}
      AND de.Fecha_Inicio BETWEEN '{fecha_inicio}' AND '{fecha_fin}';
    """
    
    columnas, resultados = ejecutar_consulta(conexion, consulta)
    if resultados:
        print(f"\n{tabulate(resultados, headers=columnas, tablefmt='grid')}\n")
    else:
        print("No se encontraron resultados\n")

def consulta_4(conexion):
    print("\nEntrenadores participando en una liga y el centro pokemon mas visitado por ellos")
    
    consulta = """
    SELECT e.ID_Entrenador, e.Nombre, e.Region_Liga, cp.Nombre AS Centro, COUNT(*) AS Visitas
    FROM DejaEncina de
    JOIN Pokemon p ON de.ID_Pokemon = p.ID_Pokemon
    JOIN Entrenador e ON p.ID_Criador = e.ID_Entrenador
    JOIN CentroPokemon cp ON de.ID_Centro = cp.ID_CentroPokemon
    JOIN EnfermeraJoy ej ON cp.ID_CentroPokemon = ej.ID_CentroPokemon
    WHERE e.Region_Liga IS NOT NULL
    GROUP BY e.ID_Entrenador, e.Nombre, e.Region_Liga, cp.Nombre
    ORDER BY e.ID_Entrenador, Visitas DESC;
    """
    
    columnas, resultados = ejecutar_consulta(conexion, consulta)
    if resultados:
        print(f"\n{tabulate(resultados, headers=columnas, tablefmt='grid')}\n")
    else:
        print("No se encontraron resultados\n")

def consulta_5(conexion):
    print("\nMostrar pokemones con mas tratamientos en un centro")
    id_centro = input("Ingrese el ID del Centro Pokemon: ")
    
    consulta = f"""
    SELECT p.Nombre AS Pokemon, COUNT(*) AS Tratamientos
    FROM DejaEncina de
    JOIN Pokemon p ON de.ID_Pokemon = p.ID_Pokemon
    JOIN CentroPokemon cp ON de.ID_Centro = cp.ID_CentroPokemon
    JOIN EnfermeraJoy ej ON cp.ID_CentroPokemon = ej.ID_CentroPokemon
    WHERE cp.ID_CentroPokemon = {id_centro}
    GROUP BY p.Nombre
    ORDER BY Tratamientos DESC;
    """
    
    columnas, resultados = ejecutar_consulta(conexion, consulta)
    if resultados:
        print(f"\n{tabulate(resultados, headers=columnas, tablefmt='grid')}\n")
    else:
        print("No se encontraron resultados\n")

def main():
    conexion = conectar_bd()
    if not conexion:
        return
    
    while True:
        print("Cliente de la base de datos Pokemon")
        print("1. Todos los pokemones intercambiados por un entrenador y la informacion de cada intercambio")
        print("2. Mostrar los pokemones con objetos equipados de un entrenador")
        print("3. Pokemones que han sido atendidos en un centro pokemon con la informacion de su entrenador en un rango de fecha")
        print("4. Entrenadores participando en una liga y el centro pokemon mas visitado por ellos")
        print("5. Mostrar pokemones con mas tratamientos en un centro")
        print("6. Salir")
        
        opcion = input("Seleccione una opcion: ")
        
        if opcion == '1':
            consulta_1(conexion)
        elif opcion == '2':
            consulta_2(conexion)
        elif opcion == '3':
            consulta_3(conexion)
        elif opcion == '4':
            consulta_4(conexion)
        elif opcion == '5':
            consulta_5(conexion)
        elif opcion == '6':
            print("\nHas salido del cliente")
            conexion.close()
            break
        else:
            print("\nOpcion no valida")

if __name__ == "__main__":
    main()