import mysql from 'mysql2'

const pool = mysql.createPool({
    host: 'localhost',
    user: 'root',
    password: '3438BMM7707m+',
    database: 'bdticketapp',
    dateStrings: true,
}).promise()

export async function getVilles() {
  // récuperer toutes les villes
  const [villes] = await pool.query("SELECT * FROM bdticketapp.ville")
  return villes
}

export async function getCourses(depart, destination) {
  // récuperer toutes les courses
  // on commence par recuperer le trajet correspondant
  const [trajet] = await pool.query(
    `SELECT * FROM bdticketapp.trajet 
    where depart = ? and destination = ?`, [depart, destination])
  // si le trajet n'existe pas, on renvoie null
  if (trajet.length === 0) return null
  // sinon on récupère les courses correspondantes
  const [courses] = await pool.query(`
    SELECT * FROM bdticketapp.course where id_trajet = ? and etat = ?`,
     [trajet[0].id_trajet, 'en attente'])
  return courses
}

export async function getFullCourses(depart, destination) {
  // récuperer toutes les courses
  // on commence par recuperer le trajet correspondant
  const [courses] = await pool.query(
    `SELECT bdticketapp.trajet.id_trajet as trajet, bdticketapp.course.id_course as course,
    depart.nom as villeProvenance, destination.nom as villeDestination,
    bdticketapp.trajet.prix as prix, DATE_FORMAT(bdticketapp.course.jour_depart, '%d/%m/%Y') as dateDepart,
    bdticketapp.course.heure_depart as heureDepart, bdticketapp.trajet.etat as etatCourse,
    bdticketapp.bus.capacite as capaciteMaximale,
    COUNT (bdticketapp.reservation.id_reservation) as nombreReservation,
    bdticketapp.course.id_bus as numeroBus
    FROM bdticketapp.trajet
    JOIN bdticketapp.course ON bdticketapp.trajet.id_trajet = bdticketapp.course.id_trajet
    JOIN bdticketapp.ville as depart ON bdticketapp.trajet.depart = depart.idVille
    JOIN bdticketapp.ville as destination ON bdticketapp.trajet.destination = destination.idVille
    JOIN bdticketapp.bus ON bdticketapp.course.id_bus = bdticketapp.bus.id_bus
    LEFT JOIN bdticketapp.reservation ON bdticketapp.course.id_course = bdticketapp.reservation.id_course
    where bdticketapp.trajet.depart = ?
    and bdticketapp.trajet.destination = ?
    GROUP BY bdticketapp.course.id_course`, [depart, destination])
  return courses
}

export async function getVille(id) {
  const [rows] = await pool.query(`
  SELECT * 
  FROM bdticketapp.ville
  WHERE id = ?
  `, [id])
  return rows[0]
}

export async function createNote(title, contents) {
  const [result] = await pool.query(`
  INSERT INTO notes (title, contents)
  VALUES (?, ?)
  `, [title, contents])
  const id = result.insertId
  return getNote(id)
}


//const reponse = await getVilles()
//console.log(reponse)