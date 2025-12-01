today = Date.current

Menu.find_or_create_by!(title: "Formule déjeuner", available_on: today) do |menu|
  menu.description = "Velouté de saison, tartine méditerranéenne, café de spécialité."
  menu.available = true
end

OffreSpeciale.find_or_create_by!(title: "Latte solidaire") do |offer|
  offer.description = "1€ reversé à l’association Voisins Solidaires."
  offer.price = 4.5
  offer.starts_on = today.beginning_of_month
  offer.ends_on = today.end_of_month
  offer.eco_tag = "Commerce équitable"
  offer.active = true
end

Reservation.find_or_create_by!(email: "contact@avenir.test", reserved_at: today.to_datetime.change(hour: 12)) do |reservation|
  reservation.name = "Équipe Avenir"
  reservation.phone = "0102030405"
  reservation.party_size = 4
  reservation.notes = "Besoin d’une prise secteur."
  reservation.status = "confirmed"
end

Commande.find_or_create_by!(email: "client@avenir.test", pickup_at: (Time.zone.now + 3.hours).change(min: 0)) do |order|
  order.name = "Claire"
  order.phone = "0607080910"
  order.details = "2 cappuccinos avoine + 2 roulés pistache."
  order.total = 18.0
  order.status = "ready"
end
