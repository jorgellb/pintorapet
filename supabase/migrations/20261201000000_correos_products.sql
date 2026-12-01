-- The zones' Correos products, under the codes Correos really uses (preregister v1, annex I).
-- The shop's first list had them wrong: PAAZE, sent as Paq Estándar, is the returns service,
-- so Correos refused every shipment. Each code becomes the product its label announced.
UPDATE public.shipping_zones
SET correos_product = CASE correos_product
  WHEN 'PAAZE' THEN 'PAFXB'  -- Paq Estándar
  WHEN 'PAFXB' THEN 'PADXA'  -- Paq Premium
  WHEN 'S0236' THEN 'PAGXC'  -- Paq Ligero
  WHEN 'PQDOM' THEN 'PAAXD'  -- Paq Azul
  WHEN 'S0107' THEN 'PAAXI'  -- Internacional Prioritario -> Paq Estándar Internacional
  WHEN 'POAZE' THEN 'PAAXI'  -- Paq Estándar Internacional
  WHEN 'S0108' THEN 'PAAXK'  -- Paquete Económico Internacional
  WHEN 'POAFXB' THEN 'PAAXH' -- Paq Premium Internacional
  WHEN 'S0076' THEN 'PAAXH'  -- EMS -> Paq Premium Internacional
END
WHERE correos_product IN ('PAAZE', 'PAFXB', 'S0236', 'PQDOM', 'S0107', 'POAZE', 'S0108', 'POAFXB', 'S0076');
