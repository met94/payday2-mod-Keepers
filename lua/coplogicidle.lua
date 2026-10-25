local key = ModPath .. '	' .. RequiredScript
if _G[key] then return else _G[key] = true end

-- LIES owns the CopLogicIdle body (detection, old action handling, jobless
-- checks, pathing, stance); Keepers only applies its order modes on top of the
-- function that is current at load time, then delegates to it.
local kpr_original_coplogicidle_queuedupdate = CopLogicIdle.queued_update

function CopLogicIdle.queued_update(data)
	local my_data = data.internal_data
	local objective = data.objective

	if objective and data.kpr_keep_position and data.is_converted then
		if Keepers:can_change_state(data.unit) then
			if data.kpr_mode == 2 then
				if not data.kpr_stand_t and data.unit:anim_data().crouch then
					data.kpr_stand_t = data.t + math.random(2, 4)
				end
				if data.kpr_stand_t and data.t > data.kpr_stand_t then
					if CopLogicAttack._chk_request_action_stand(data) then
						data.kpr_stand_t = nil
					end
				end
			elseif data.kpr_mode == 3 and mvector3.distance(data.kpr_keep_position, data.unit:movement():m_pos()) > 50 then
				objective.in_place = nil
				CopLogicBase._exit(data.unit, 'travel')
				return
			elseif data.kpr_mode == 4 then
				if not my_data.kpr_wait_cover_t then
					my_data.kpr_wait_cover_t = data.t
				elseif data.t - my_data.kpr_wait_cover_t > 1 then
					local area = managers.groupai:state():get_area_from_nav_seg_id(managers.navigation:get_nav_seg_from_pos(data.kpr_keep_position))
					local cover = managers.navigation:find_cover_in_nav_seg_1(area.nav_segs)
					local gotopos = cover and cover[1] or managers.navigation:find_random_position_in_segment(data.unit:movement():nav_tracker():nav_segment())
					if gotopos then
						objective.in_place = nil
						data.kpr_keep_position = mvector3.copy(gotopos)
						data.unit:base().kpr_keep_position = data.kpr_keep_position
						CopLogicBase._exit(data.unit, 'travel')
					end
					return
				end
			end
		end
	end

	return kpr_original_coplogicidle_queuedupdate(data)
end
