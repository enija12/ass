CREATE TABLE vietas (
    id             INT          NOT NULL AUTO_INCREMENT,
    nosaukums      VARCHAR(100) NOT NULL,
    adrese         VARCHAR(200) NOT NULL,
    max_kapacitate INT          NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE darbinieki (
    id             INT         NOT NULL AUTO_INCREMENT,
    vards          VARCHAR(50) NOT NULL,
    uzvards        VARCHAR(50) NOT NULL,
    talruna_numurs VARCHAR(20) NOT NULL,
    amats          VARCHAR(50) NOT NULL,
    vieta_id       INT         NOT NULL,
    slimo          BOOLEAN     NOT NULL DEFAULT FALSE,
    PRIMARY KEY (id),
    CONSTRAINT fk_darbinieki_vieta
        FOREIGN KEY (vieta_id) REFERENCES vietas(id)
);

CREATE TABLE pasutijumi (
    id               INT            NOT NULL AUTO_INCREMENT,
    kopeja_summa     DECIMAL(10, 2) NOT NULL,
    datums_laiks     DATETIME       NOT NULL,
    piegades_adrese  VARCHAR(200)   NOT NULL,
    klienta_talrunis VARCHAR(20)    NOT NULL,
    darbinieks_id    INT            NOT NULL,
    vieta_id         INT            NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_pasutijumi_darbinieks
        FOREIGN KEY (darbinieks_id) REFERENCES darbinieki(id),
    CONSTRAINT fk_pasutijumi_vieta
        FOREIGN KEY (vieta_id) REFERENCES vietas(id)
);

INSERT INTO vietas (nosaukums, adrese, max_kapacitate) VALUES
    ('Centra virtuve',   'Elizabetes iela 333', 50),
    ('Ziemeļu virtuve',  'Brīvības iela 18',    40),
    ('Pārdaugavas bāze', 'Krasta iela 2',        35);

INSERT INTO darbinieki (vards, uzvards, talruna_numurs, amats, vieta_id, slimo) VALUES
    ('Anna',    'Kalniņa',   '+37125555555', 'kurjers',   1, FALSE),
    ('Mārtiņš', 'Bērziņš',   '+37129111222', 'operators', 1, TRUE),
    ('Ieva',    'Ozoliņa',   '+37126333444', 'kurjers',   2, FALSE),
    ('Jānis',   'Liepiņš',   '+37127555666', 'operators', 2, TRUE),
    ('Sanita',  'Upīte',     '+37128777888', 'kurjers',   3, FALSE);

INSERT INTO pasutijumi (kopeja_summa, datums_laiks, piegades_adrese, klienta_talrunis, darbinieks_id, vieta_id) VALUES
    (28.50, '2024-03-15 19:45:00',       'Krasta iela 25-12',     '+37126666666', 1, 1),
    (14.90, '2024-03-20 12:10:00',       'Tērbatas iela 5-3',     '+37121234567', 1, 1),
    (42.00, '2024-04-01 18:00:00',       'Stabu iela 11-2',       '+37127654321', 3, 2),
    (19.75, '2024-04-05 20:30:00',       'Dzirnavu iela 99-1',    '+37129988776', 3, 2),
    (55.20, '2024-04-10 17:15:00',       'Aglonas iela 3-7',      '+37125544332', 5, 3),
    (11.00, '2024-04-12 13:00:00',       'Miera iela 22-4',       '+37126612345', 5, 3),
    (33.60, '2024-04-15 21:05:00',       'Brīvības gatve 180-6',  '+37128811223', 1, 1),
    (22.40, NOW() - INTERVAL 5 DAY,      'Lāčplēša iela 7-1',    '+37121199887', 3, 2),
    (47.80, NOW() - INTERVAL 10 DAY,     'Valdemāra iela 14-3',  '+37126677889', 5, 3),
    (16.30, NOW() - INTERVAL 25 DAY,     'Merķeļa iela 3-2',     '+37129900112', 1, 1);

SELECT
    id,
    vards,
    uzvards,
    talruna_numurs,
    amats
FROM darbinieki
WHERE slimo = TRUE;

SELECT
    COUNT(*) AS pasutijumu_skaits_30_dienas
FROM pasutijumi
WHERE datums_laiks >= NOW() - INTERVAL 30 DAY;

SELECT
    d.id,
    d.vards,
    d.uzvards,
    COUNT(p.id) AS pienemto_pasutijumu_skaits
FROM darbinieki d
LEFT JOIN pasutijumi p ON p.darbinieks_id = d.id
GROUP BY d.id, d.vards, d.uzvards
ORDER BY pienemto_pasutijumu_skaits DESC;

SELECT
    v.id,
    v.nosaukums,
    MAX(p.kopeja_summa) AS lielaka_pasutijuma_summa
FROM vietas v
LEFT JOIN pasutijumi p ON p.vieta_id = v.id
GROUP BY v.id, v.nosaukums
ORDER BY lielaka_pasutijuma_summa DESC;

SELECT
    d.id,
    d.vards,
    d.uzvards,
    ROUND(AVG(p.kopeja_summa), 2) AS videja_pasutijuma_summa
FROM darbinieki d
LEFT JOIN pasutijumi p ON p.darbinieks_id = d.id
GROUP BY d.id, d.vards, d.uzvards
ORDER BY videja_pasutijuma_summa DESC;
