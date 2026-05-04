-- Konsep Dasar: Trigonometri & Tables
local orbit = {
    centerX = 400,
    centerY = 300,
    radius = 150,
    angle = 0,
    speed = 5,
    size = 15
}

local obstacles = {}
local score = 0
local isGameOver = false

function love.load()
    love.window.setTitle("Orbital Dodge - Evelyn")
    love.window.setMode(800, 600)
end

function love.update(dt)
    if not isGameOver then
        -- 1. Kontrol Orbit Pemain (Gunakan Panah Kiri/Kanan)
        if love.keyboard.isDown("left") then
            orbit.angle = orbit.angle - orbit.speed * dt
        elseif love.keyboard.isDown("right") then
            orbit.angle = orbit.angle + orbit.speed * dt
        end

        -- 2. Munculkan Rintangan dari Luar Layar
        if math.random() < 0.03 then
            local startAngle = math.random() * math.pi * 2
            table.insert(obstacles, {
                x = 400 + math.cos(startAngle) * 500,
                y = 300 + math.sin(startAngle) * 500,
                speed = 200
            })
        end

        -- 3. Update Rintangan (Menuju Pusat)
        for i = #obstacles, 1, -1 do
            local obs = obstacles[i]
            local dirX = 400 - obs.x
            local dirY = 300 - obs.y
            local dist = math.sqrt(dirX^2 + dirY^2)
            
            obs.x = obs.x + (dirX/dist) * obs.speed * dt
            obs.y = obs.y + (dirY/dist) * obs.speed * dt

            -- Cek Tabrakan dengan Pemain (Circular Collision)
            local px = orbit.centerX + math.cos(orbit.angle) * orbit.radius
            local py = orbit.centerY + math.sin(orbit.angle) * orbit.radius
            local pDist = math.sqrt((obs.x - px)^2 + (obs.y - py)^2)

            if pDist < 20 then isGameOver = true end
            
            -- Hapus jika sampai pusat & tambah skor
            if dist < 10 then 
                table.remove(obstacles, i) 
                score = score + 1
            end
        end
    end
end

function love.draw()
    -- Background Estetik (Dark Purple/Navy)
    love.graphics.clear(0.05, 0.05, 0.1)

    -- Gambar Orbit (Lingkaran Tipis)
    love.graphics.setColor(0.3, 0.3, 0.5)
    love.graphics.circle("line", orbit.centerX, orbit.centerY, orbit.radius)

    -- Gambar Player (Neon Mint)
    local px = orbit.centerX + math.cos(orbit.angle) * orbit.radius
    local py = orbit.centerY + math.sin(orbit.angle) * orbit.radius
    love.graphics.setColor(0.4, 1, 0.8)
    love.graphics.circle("fill", px, py, orbit.size)

    -- Gambar Rintangan (Soft Red)
    love.graphics.setColor(1, 0.4, 0.4)
    for _, obs in ipairs(obstacles) do
        love.graphics.circle("fill", obs.x, obs.y, 10)
    end

    -- Teks Skor & Status
    love.graphics.setColor(1, 1, 1)
    love.graphics.print("SCORE: " .. score, 20, 20, 0, 1.5, 1.5)
    if isGameOver then
        love.graphics.printf("GAME OVER", 0, 280, 800, "center", 0, 2, 2)
    end
end