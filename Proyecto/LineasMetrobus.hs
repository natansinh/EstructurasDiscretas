module LineasMetrobus where

type Estacion = String

data Linea = Linea
  { numeroLinea :: Int
  , nombreLinea :: String
  , estaciones  :: [Estacion]
  } deriving (Eq, Show, Ord)

-- Línea 1 (Roja)
linea1 :: Linea
linea1 = Linea
  { numeroLinea = 1
  , nombreLinea = "Roja"
  , estaciones  =
      [ "Indios Verdes", "Deportivo 18 de Marzo", "Euzkaro", "Potrero"
      , "La Raza", "Circuito", "San Simón", "Manuel González", "Buenavista"
      , "El Chopo", "Revolución", "Plaza de la República", "Reforma"
      , "Hamburgo", "Glorieta Insurgentes", "Durango", "Álvaro Obregón"
      , "Sonora", "Campeche", "Chilpancingo", "Nuevo León", "La Piedad"
      , "Poliforum", "Nápoles", "Colonia del Valle", "Ciudad de los Deportes"
      , "Parque Hundido", "Félix Cuevas", "Río Churubusco"
      , "Teatro de los Insurgentes", "José María Velasco", "Francia"
      , "Olivo", "Altavista", "La Bombilla", "Doctor Gálvez"
      , "Ciudad Universitaria", "Centro Cultural Universitario", "Perisur"
      , "Villa Olímpica", "Corregidora", "Ayuntamiento", "Fuentes Brotantes"
      , "Santa Úrsula", "La Joya", "El Caminero"
      ]
  }

-- Línea 2 (Morada)
linea2 :: Linea
linea2 = Linea
  { numeroLinea = 2
  , nombreLinea = "Morada"
  , estaciones  =
      [ "Tepalcates", "Canal de San Juan", "General Antonio de León"
      , "Nicolás Bravo", "Constitución de Apatzingán", "CCH Oriente"
      , "Leyes de Reforma", "Del Moral", "Río Frío", "Rojo Gómez"
      , "Río Mayo", "Río Tecolutla", "El Rodeo", "UPIICSA", "Iztacalco"
      , "Goma", "Tlacotal", "Canela", "Coyuya", "La Viga", "Andrés Molina"
      , "Las Américas", "Xola", "Álamos", "Centro SCOP", "Doctor Vértiz"
      , "Etiopía", "Amores", "Viaducto", "Nuevo León", "Escandón"
      , "Patriotismo", "De La Salle", "Parque Lira", "Antonio Maceo"
      , "Tacubaya"
      ]
  }

-- Línea 3 (Verde)
linea3 :: Linea
linea3 = Linea
  { numeroLinea = 3
  , nombreLinea = "Verde"
  , estaciones  =
      [ "Tenayuca", "San José de la Escalera", "Progreso Nacional", "Tres Anegas"
      , "Júpiter", "La Patera", "Poniente 146", "Montevideo", "Poniente 134"
      , "Poniente 128", "Magdalena de las Salinas", "Coltongo", "Cuitláhuac"
      , "Héroe de Nacozari", "Hospital La Raza", "La Raza", "Circuito", "Tolnahuac"
      , "Tlatelolco", "Ricardo Flores Magón", "Guerrero", "Buenavista", "Mina", "Hidalgo"
      , "Juárez", "Balderas", "Cuauhtémoc", "Jardín Pushkin", "Hospital General"
      , "Doctor Márquez", "Centro Médico", "Obrero Mundial", "Etiopía", "Luz Saviñón"
      , "Eugenia", "División del Norte", "Miguel Laurent", "Pueblo Santa Cruz Atoyac"
      ]
  }

-- Línea 5 (Fucsia)
linea5 :: Linea
linea5 = Linea
  { numeroLinea = 5
  , nombreLinea = "Fucsia"
  , estaciones  =
      [ "Río de los Remedios", "314 Memorial New's Divine", "5 de mayo"
      , "Vasco de Quiroga", "El Coyol", "Preparatoria 3", "San Juan de Aragón"
      , "Río de Guadalupe", "Talismán", "Victoria", "Oriente 101"
      , "Río Santa Coleta", "Río Consulado", "Canal del Norte"
      , "Deportivo Eduardo Molina", "Mercado Morelos"
      , "Archivo General de la Nación", "San Lázaro", "Moctezuma"
      , "Venustiano Carranza", "Avenida del Taller", "Mixiuhca"
      , "Hospital General Troncoso", "Coyuya", "El Recreo", "Oriente 116"
      , "Colegio de Bachilleres 3", "Canal de Apatlaco", "Apatlaco"
      , "Aculco", "Churubusco Oriente", "Escuadrón 201"
      , "Atanasio G. Saravia", "Ermita Iztapalapa", "Ganaderos"
      , "Pueblo de los Reyes", "Barrio San Antonio", "Calzada Taxqueña"
      , "Cafetales", "ESIME Culhuacán", "Manuela Sáenz", "La Virgen"
      , "Tepetlapa", "Las Bombas", "Vista Hermosa", "Calzada del Hueso"
      , "Cañaverales", "Muyuguarda", "Circuito Cuemanco", "DIF Xochimilco"
      , "Preparatoria 1"
      ]
  }

lineasMetrobus :: [Linea]
lineasMetrobus = [linea1, linea2, linea3, linea5]