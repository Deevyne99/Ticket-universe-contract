// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;
import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

// Layout of the contract file:
// version
// imports
// errors
// interfaces, libraries, contract
// Inside Contract:
// Type declarations
// State variables
// Events
// Modifiers
// Functions
// Layout of Functions:
// constructor
// receive function (if exists)
// fallback function (if exists)
// external
// public
// internal
// private
// view & pure functions

/**
 * @title TicketUniverse
 * @author Deevyne99
 * @notice This implements a simple ticketing smart contract
 * @dev This is an example of a simple ticketing contract.
 */
/**
 * 
 * Errors:
 Event does not exist
Event already exists
Ticket type index is invalid
Seat is already taken
Ticket supply is sold out
Wrong ETH amount sent
Ticket has already been used
Token does not exist

Events:
EventCreated — should carry the event ID and the event name. Index the event ID.
TicketMinted — should carry the token ID, the event ID, and the buyer address. Index the event ID and buyer address.
TicketUsed — should carry the token ID. Index the token ID.
 */

//This smart contract allows event organizers to create events with different ticket types (Regular, VIP, Early Bird) and manage ticket sales. Buyers can purchase tickets, which are represented as ERC721 tokens. Each ticket has associated data such as the event it belongs to, the ticket type, seat number, and ownership information. The contract also tracks seat availability to prevent double booking.

contract TicketUniverse is ERC721, Ownable {
    uint256 private s_eventCount;
    uint256 private s_ticketIdCounter;

    struct TicketType {
        string name; // "Regular", "VIP", "EarlyBird"
        uint256 price; // in wei
        uint256 supply; // max tickets for this type
        uint256 sold; // starts at 0, increments on every purchase
    }

    struct EventDetails {
        string name; // "Afrobeats Nite"
        uint256 date; // December 15, 2025 as a Unix timestamp
        string venue; // "Eko Hotel"
        bool exists; // confirms this event was actually created
        TicketType[] ticketTypes; // [Regular, VIP, EarlyBird]
    }

    struct TokenData {
        uint256 eventId; // which event this ticket belongs to
        uint256 ticketTypeIndex; // index into the event's ticketTypes array (0=Regular, 1=VIP etc)
        uint256 seatNumber; // the seat the buyer selected
        address owner; // the wallet that purchased this ticket
        bool isUsed; // false by default, flipped to true at the door
    }

    mapping(uint256 => TokenData) private _tokenData;
    mapping(uint256 => EventDetails) public events;
    // eventId => ticketTypeIndex => seatNumber => isTaken
    mapping(uint256 => mapping(uint256 => mapping(uint256 => bool)))
        private s_seatIsTaken;

    constructor() ERC721("TicketUniverse", "TU") Ownable(msg.sender) {}

    function createEvent() returns () {}

    function getSingleEvent(
        uint256 eventId
    ) public view returns (EventDetails memory) {
        require(events[eventId].exists, "Event does not exist");
        return events[eventId];
    }

    function purchaseTicket(
        uint256 eventId,
        uint256 ticketTypeIndex,
        uint256 seatNumber
    ) returns () {}

    function getAllEvents() public view returns (EventDetails[] memory) {
        EventDetails[] memory allEvents = new EventDetails[](s_eventCount);
        for (uint256 i = 0; i < s_eventCount; i++) {
            allEvents[i] = events[i];
        }
        return allEvents;
    }
}
