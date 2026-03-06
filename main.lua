
N = 3
Scale = 8
Tiles = {}
Tiles_visible = true

function is_overlapping(curr, other)
	if (curr[1] < other[1]) then
		for y=0, N - 1 do
			for x=1, N - 1 do
				if (Tiles[curr[1]][curr[2]].data:getPixel(x, y) ~= Tiles[other[1]][other[2]].data:getPixel(x, y)) then
					return false
				end
			end
		end
	end

	return true
end

function love.load()
	love.graphics.setDefaultFilter('nearest', 'nearest', 0)

	Sample_data = love.image.newImageData("City.png")
	Sample_img = love.graphics.newImage(Sample_data)

	--	make tileset
	for i=0, Sample_data:getHeight() - 1 do
		Tiles[i + 1] = {}

		for j=0, Sample_data:getWidth() - 1 do
			local new_tile = {}

			new_tile.data = love.image.newImageData(N, N)
			for x=0, N - 1 do
				for y=0, N - 1 do
					local src_x = x + j
					local src_y = y + i

					if (src_x >= Sample_data:getWidth()) then
						src_x = src_x % Sample_data:getWidth()
					end
					if (src_y >= Sample_data:getHeight()) then
						src_y = src_y % Sample_data:getHeight()
					end
					new_tile.data:setPixel(x, y, Sample_data:getPixel(src_x, src_y))
				end
			end

			new_tile.img = love.graphics.newImage(new_tile.data)

			new_tile.sides = {{}, {}, {}, {}}

			Tiles[i + 1][j + 1] = new_tile
		end
	end

	--	calculate neighbours
	for y=1, #Tiles do
		for x=1, #Tiles[y] do
			local dir_overlap = 0

			if (is_overlapping({x, y}, {x + 1, y})) then
				table.insert(Tiles[y][x].sides[1], {x + 1, y})
			end
		end
	end
end

function love.update(dt)

end

function love.keypressed(key, scancode, isrepeat)
	if (key == "t") then
		Tiles_visible = not Tiles_visible
	end
end

function love.draw()
	if (Tiles.visible) then
		for y=1, #Tiles do
			for x=1, #Tiles[y] do
				love.graphics.setColor(1, 1, 1, 1)
				love.graphics.draw(Tiles[y][x].img, x * N * Scale, y * N * Scale,
					0, Scale, Scale, 0, 0)
				love.graphics.setColor(0, 1, 1, 1)
				love.graphics.rectangle('line', x * N * Scale,
					y * N * Scale, N * Scale, N * Scale)
			end
		end
	end
end
