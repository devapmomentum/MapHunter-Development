-- Populate English translations for the initial merchandise seed data.

UPDATE merchandise_items SET
  name_en        = 'MapHunter Edition T-Shirt',
  subtitle_en    = 'Limited Edition 2026',
  category_en    = 'Clothing',
  description_en = 'High-quality shirt with the MapHunter logo in neon reflective finish. Perfect for your night adventures.'
WHERE name = 'Camiseta MapHunter Edition';

UPDATE merchandise_items SET
  name_en        = 'Cyberpunk Cap',
  subtitle_en    = 'Adjustable & Breathable',
  category_en    = 'Accessories',
  description_en = 'Cap with 3D embroidery and carbon fiber visor details. One size fits all.'
WHERE name = 'Gorra Cyberpunk';

UPDATE merchandise_items SET
  name_en        = 'Hunter Thermal Bottle',
  subtitle_en    = 'Keeps Cold 24h / Hot 12h',
  category_en    = 'Equipment',
  description_en = 'Stainless steel bottle with LED temperature sensor on the lid.'
WHERE name = 'Botella Térmica Hunter';

UPDATE merchandise_items SET
  name_en        = 'Metal Clover Keychain',
  subtitle_en    = 'Zamak with Gold Plating',
  category_en    = 'Collectibles',
  description_en = 'Solid keychain shaped like the MapHunter clover. A lucky charm for your hunts.'
WHERE name = 'Llavero Metálico Trébol';
