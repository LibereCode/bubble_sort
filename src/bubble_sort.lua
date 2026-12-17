--- speed: ~10930 ms

---Length of data list.
local DATA_LEN = 32769 ---@type integer

---Will sort the list `data` with the shitty ass algorithm *bubble-sort*.
---@param data integer[] numbers to be sorted
local function bubble_sort(data)
    local dirty = false ---@type boolean
    while true do
        for i = 1, DATA_LEN - 1 do
            if data[i] > data[i + 1] then
                data[i], data[i + 1] = data[i + 1], data[i]
                dirty = true
            end
        end
        if not dirty then
            break
        end
        dirty = false
    end
end

--- `main()` LARP
do
    local data = {} ---@type integer[]
    for i = DATA_LEN, 1, -1 do
        data[DATA_LEN - i + 1] = i - 1
    end
    local start = os.clock()
    bubble_sort(data)
    local elapsed_ms = (os.clock() - start) * 1000.0 ---@type number

    print(string.format("Sorted %d items in %.2f ms", DATA_LEN, elapsed_ms))
end
