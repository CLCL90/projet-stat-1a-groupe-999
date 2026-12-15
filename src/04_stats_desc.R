loto_temp <- loto |> filter(nombre_de_gagnant_au_rang1>0)

mean((loto |> filter(nombre_de_gagnant_au_rang1>0))$rapport_du_rang1)

(loto |>  count(nombre_de_gagnant_au_rang1>0))/nrow(loto)

loto$nb_grilles_estime <- loto$nombre_de_gagnant_au_rang9/0.0925


sum((loto |> filter(jour_de_tirage == "LUNDI"))$nb_grilles_estime)/sum(loto$nb_grilles_estime)
sum((loto |> filter(jour_de_tirage == "MERCREDI"))$nb_grilles_estime)/sum(loto$nb_grilles_estime)
sum((loto |> filter(jour_de_tirage == "SAMEDI"))$nb_grilles_estime)/sum(loto$nb_grilles_estime)


mean((loto |> filter(jour_de_tirage == "LUNDI"))$nb_grilles_estime)

loto |> group_by(jour_de_tirage) |> summarize(moy = mean(nb_grilles_estime))

loto |>
  mutate(
    moyenne_numeros = rowMeans(across(starts_with("boule_")))
  ) |>
  ggplot(aes(x = moyenne_numeros)) +
  geom_histogram(
    bins = 50,
    fill = "steelblue",
    color = "white"
  ) +
  labs(
    title = "Distribution de la moyenne des cinq numéros tirés",
    x = "Moyenne des cinq numéros",
    y = "Nombre de tirages"
  ) +
  theme_minimal()
