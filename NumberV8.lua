--!strict
local tab = {}
local inf: number = 1/0
local nan: number = 0/0
local pi: number = 3.141592653589793
local tau: number = 6.283185307179586
local hpi: number = 1.5707963267948966
local inln2: number = 1.4426950408889634
local ln2: number = 0.6931471805599453
local ln10: number = 2.302585092994046
local e: number = 2.718281828459045
local alpha = {} do
	for i = string.byte('a'), string.byte('z') do
		table.insert(alpha, string.char(i))
	end
end
tab.pi, tab.tau, tab.huge, tab.e = pi, tau, inf, e
local first = {'', 'U', 'D', 'T', 'Qd', 'Qn', 'Sx', 'Sp', 'Oc', 'No'}
local second = {'', 'De', 'Vt', 'Tg', 'qg', 'Qg', 'sg', 'Sg', 'Og', 'Ng'}
local third = {'', 'Ce'}
local beginning = {'', 'k', 'm', 'b'}
function tab.suffixPart(index: number): string
	local hund = math.floor(index/100)
	index=index%100
	local ten,one = math.floor(index/10), index%10
	return (first[one+1] or '') .. (second[ten+1] or '') .. (third[hund+1] or '')
end

function tab.abs(x: number): number
	return (x >=0 and x) or -x
end

function tab.sign(x: number): number
	return (x > 0 and 1) or (x < 0 and -1) or 0
end

function tab.min(a: number, b: number): number
	return (a < b and a) or b
end

function tab.max(a: number, b: number): number
	return (a > b and a) or b
end

function tab.clamp(a: number, b: number, c: number): number
	return (a < b and b) or (a > c and c) or a
end

function tab.floor(x: number): number
	if x >= 0 then
		return x - (x-(x//1))
	else
		local i = x//1
		if i == x then return i else return i -1 end
	end
end

function tab.ceil(x: number): number
	if x % 1 == 0 then return x end
	if x >= 0 then return x - (x%1)+1 end
	return x-(x%1)
end

function tab.round(x: number): number
	if x >= 0 then
		local i = x%1
		return x - i + (i>=0.5 and 1 or 0)
	else
		local i = (-x) % 1
		return x + i - (i>=0.5 and 1 or 0)
	end
end

function tab.floord(x: number, decimal: number?): number
	decimal = decimal or 0
	local i = 1
	if decimal > 0 then
		for _ = 1, decimal:: number do
			i*=10
		end
	elseif decimal < 0 then
		for _ =1, -decimal:: number do
			i/=10
		end
	end
	return (x*i)//1/i
end

function tab.floor2(a: number): number
	return a -(a%1)
end

function tab.short(x: number, canDecimal: number?): string
	canDecimal = canDecimal or 2
	if x < 1e3 then return tostring(tab.floor(x)) end
	local exp = math.floor(math.log10(x))
	local index = math.floor(exp/3)
	local man = tab.floord(x/10^(index*3), canDecimal)
	local start = #beginning-1
	if index <= start then
		return man .. beginning[index+1]
	else
		return man .. tab.suffixPart(index-start)
	end
end

function tab.createAlpha(index: number): string
	local fir = alpha[math.floor((index-1)/26)+1] or '?'
	local sec = alpha[((index-1)%26)+1] or '?'
	return fir .. sec
end

function tab.format(x: number, canDecimal: number?): string
	if x >= 1e15 then
		local exp = math.floor(math.log10(x))
		local index = math.floor((exp-15)/3)+1
		local man = x/(10^(15+(index-1)*3))
		local alp = tab.createAlpha(index)
		return tab.floord(man, canDecimal) .. alp
	else
		return tab.short(x, canDecimal)
	end
end

function tab.me(val1: number, val2: number): boolean
	return val1>val2
end
function tab.le(val1: number, val2: number): boolean
	return val1<val2
end
function tab.eq(val1: number, val2: number): boolean
	return val1==val2
end
function tab.meeq(val1: number, val2: number): boolean
	return val1>=val2
end
function tab.leeq(val1: number, val2: number): boolean
	return val1<=val2
end

function tab.add(val1: number, val2: number)
	return val1+val2
end

function tab.neg(val1: number)
	return -val1
end

function tab.sub(val1: number, val2: number)
	local sub = tab.add(val1, tab.neg(val2))
	if tab.le(sub, 0) then return 0 end
	return sub
end

function tab.mul(val1: number, val2:number)
	return val1*val2
end

function tab.inv(val1: number)
	return 1/val1
end

function tab.div(val1: number, val2: number)
	local mul = tab.mul(val1, tab.inv(val2))
	return mul
end

function tab.mod(val1: number, val2: number)
	assert(val2 ~= 0, 'Modulo by 0')
	local r = val1 % val2
	return r < 0 and r+val2 or r
end

function tab.fmod(val1: number, val2: number)
	return val1-val2*math.floor(val1/val2)
end

function tab.trunc(val: number)
	return val>= 0 and math.floor(val) or math.ceil(val)
end

function tab.modf(val1: number)
	local int = tab.trunc(val1)
	local frac = val1-int
	return int, frac
end

return tab