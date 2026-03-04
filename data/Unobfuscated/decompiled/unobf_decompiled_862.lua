
local _Styles = game:GetService('ReplicatedStorage').Styles
local _Moves = game:GetService('ReplicatedStorage').Moves
local _ = game:GetService('ReplicatedStorage').Sounds

if _Moves.GSniperShoot:FindFirstChild('Pellets') then
    _Moves.GSniperShoot:FindFirstChild('Pellets').Value = '25'
else
    local _IntValue = Instance.new('IntValue')

    _IntValue.Name = 'Pellets'
    _IntValue.Value = '250'
    _IntValue.Parent = _Moves.GSniperShoot
end

_Moves.GSniperShoot.Interval.Value = '0'
_Styles.BatHolding.Strike1.Value = 'GSniperShoot'
_Styles.BatHolding.H_Standing.Value = 'H_SMG'
_Styles.BeastHolding.Strike1.Value = 'GSniperShoot'
_Styles.BeastHolding.H_Standing.Value = 'H_SMG'
_Styles.BeastMedHolding.Strike1.Value = 'GSniperShoot'
_Styles.BeastMedHolding.H_Standing.Value = 'H_SMG'
_Styles.Blade.Strike1.Value = 'GSniperShoot'
_Styles.Blade.H_Standing.Value = 'H_SMG'
_Styles.HeavyHammer.Strike1.Value = 'GSniperShoot'
_Styles.HeavyHammer.H_Standing.Value = 'H_SMG'
_Styles.HeavyHolding.Strike1.Value = 'GSniperShoot'
_Styles.HeavyHolding.H_Standing.Value = 'H_SMG'
_Styles.Holding.Strike1.Value = 'GSniperShoot'
_Styles.Holding.H_Standing.Value = 'H_SMG'
_Styles.OneHandedBlade.Strike1.Value = 'GSniperShoot'
_Styles.OneHandedBlade.H_Standing.Value = 'H_SMG'
_Styles.OneHandedHolding.Strike1.Value = 'GSniperShoot'
_Styles.OneHandedHolding.H_Standing.Value = 'H_SMG'
_Styles.OneHandedShocker.Strike1.Value = 'GSniperShoot'
_Styles.OneHandedShocker.H_Standing.Value = 'H_SMG'
_Styles.Pistol.Strike1.Value = 'GSniperShoot'
_Styles.Pistol.H_Standing.Value = 'H_SMG'
_Styles.Tonfa.Strike1.Value = 'GSniperShoot'
_Styles.Tonfa.H_Standing.Value = 'H_SMG'
