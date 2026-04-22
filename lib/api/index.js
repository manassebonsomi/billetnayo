import express from 'express'

import { getVilles, getCourses, getFullCourses } from './database.js'

const app = express()

app.use(express.json())

app.get("/villes", async (req, res) => {
  const items = await getVilles()
  res.send(items)
})

app.get("/courses/:idDepart/:idDestination", async (req, res) => {
  // récupère les courses selon les idDepart et idDestination
  const idDepart = req.params.idDepart
  const idDestination = req.params.idDestination
  const courses = await getCourses(idDepart, idDestination)
  res.send(courses)
})

app.get("/fullcourses/:idDepart/:idDestination", async (req, res) => {
  // récupère toutes les infos de la course selon les idDepart et idDestination
  // en faisant des jointures
  const idDepart = req.params.idDepart
  const idDestination = req.params.idDestination
  const courses = await getFullCourses(idDepart, idDestination)
  res.send(courses)
})

app.get("/notes/:id", async (req, res) => {
  const id = req.params.id
  const note = await getNote(id)
  res.send(note)
})

app.post("/notes", async (req, res) => {
  const { title, contents } = req.body
  const note = await createNote(title, contents)
  res.status(201).send(note)
})


app.use((err, req, res, next) => {
  console.error(err.stack)
  res.status(500).send('Something broke')
})

app.listen(5000, () => {
  console.log('Le serveur écoute sur le port 5000')
  console.log('Le serveur en écoute sur http://localhost:5000')
})