// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title ReputeNet: Blockchain-Based Digital Identity and Reputation Scoring
 * @dev This contract manages user identities and their reputation scores
 *      using blockchain for transparency and immutability.
 */
contract ReputeNet {
    // Struct to hold user profile data
    struct UserProfile {
        string name;
        string email;
        uint256 reputationScore;
        bool isRegistered;
    }

    // Mapping of user wallet address to their profile
    mapping(address => UserProfile) private users;

    // Event declarations
    event UserRegistered(address indexed user, string name, string email);
    event ReputationUpdated(address indexed user, uint256 newScore);

    /**
     * @notice Register a new user on ReputeNet
     * @param _name The name of the user
     * @param _email The email address of the user
     */
    function registerUser(string memory _name, string memory _email) external {
        require(!users[msg.sender].isRegistered, "User already registered");
        users[msg.sender] = UserProfile(_name, _email, 0, true);
        emit UserRegistered(msg.sender, _name, _email);
    }

    /**
     * @notice Update the reputation score of a registered user
     * @param _user Address of the user whose reputation is updated
     * @param _newScore New reputation score
     */
    function updateReputation(address _user, uint256 _newScore) external {
        require(users[_user].isRegistered, "User not registered");
        users[_user].reputationScore = _newScore;
        emit ReputationUpdated(_user, _newScore);
    }

    /**
     * @notice Retrieve the user profile details
     * @param _user Address of the user
     * @return name, email, reputationScore
     */
    function getUserProfile(address _user)
        external
        view
        returns (string memory, string memory, uint256)
    {
        require(users[_user].isRegistered, "User not registered");
        UserProfile memory user = users[_user];
        return (user.name, user.email, user.reputationScore);
    }
}
