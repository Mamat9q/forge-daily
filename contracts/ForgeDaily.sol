// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title ForgeDaily
/// @notice A simple daily check-in and streak tracker for the LitVM
///         LiteForge testnet. One check-in per wallet per UTC day.
///         No funds are held, no owner, no admin functions.
contract ForgeDaily {
    struct UserStats {
        uint64 streak;
        uint64 bestStreak;
        uint64 totalCheckIns;
        uint64 lastDay;
    }

    mapping(address => UserStats) private _stats;

    uint256 public totalUsers;
    uint256 public totalCheckIns;

    event CheckedIn(
        address indexed user,
        uint256 indexed day,
        uint256 streak,
        uint256 totalCheckIns
    );

    error AlreadyCheckedInToday();

    /// @notice Current UTC day number (days since unix epoch).
    function currentDay() public view returns (uint256) {
        return block.timestamp / 1 days;
    }

    /// @notice Check in for today. Reverts if already checked in today.
    function checkIn() external {
        uint256 today = currentDay();
        UserStats storage s = _stats[msg.sender];

        if (s.lastDay == today) revert AlreadyCheckedInToday();

        if (s.totalCheckIns == 0) {
            totalUsers += 1;
        }

        if (s.lastDay != 0 && s.lastDay == today - 1) {
            s.streak += 1;
        } else {
            s.streak = 1;
        }

        if (s.streak > s.bestStreak) {
            s.bestStreak = s.streak;
        }

        s.lastDay = uint64(today);
        s.totalCheckIns += 1;
        totalCheckIns += 1;

        emit CheckedIn(msg.sender, today, s.streak, s.totalCheckIns);
    }

    /// @notice Stats for a wallet. `streak` is reported as 0 if the
    ///         last check-in was before yesterday (streak broken).
    function stats(address user)
        external
        view
        returns (
            uint256 streak,
            uint256 bestStreak,
            uint256 userTotalCheckIns,
            uint256 lastDay,
            bool checkedInToday
        )
    {
        UserStats storage s = _stats[user];
        uint256 today = currentDay();
        checkedInToday = s.lastDay == today;
        streak = (checkedInToday || s.lastDay == today - 1) ? s.streak : 0;
        bestStreak = s.bestStreak;
        userTotalCheckIns = s.totalCheckIns;
        lastDay = s.lastDay;
    }
}
