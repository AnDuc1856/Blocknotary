// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title DocumentNotary
 * @notice Công chứng tài liệu số bằng Blockchain.
 *         Chỉ lưu SHA-256 của tài liệu, KHÔNG lưu file gốc.
 *         - documentId : keccak256(mã hồ sơ) do giao diện web tính
 *         - fileHash   : SHA-256 của file (32 byte)
 */
contract DocumentNotary {
    struct Version {
        uint64 versionNumber;
        bytes32 fileHash;
        address recordedBy;
        uint64 timestamp;
    }

    struct Document {
        bool exists;
        address owner;
        Version[] versions;
    }

    mapping(bytes32 => Document) private documents;

    /// @notice Đăng ký tài liệu mới. Người gọi hàm trở thành chủ sở hữu.
    function registerDocument(bytes32 documentId, bytes32 fileHash) external {
        require(documentId != bytes32(0), "Invalid document id");
        require(fileHash != bytes32(0), "Invalid file hash");
        Document storage d = documents[documentId];
        require(!d.exists, "Document already exists");

        d.exists = true;
        d.owner = msg.sender;
        d.versions.push(Version(1, fileHash, msg.sender, uint64(block.timestamp)));
    }

    /// @notice Thêm phiên bản mới. Chỉ chủ sở hữu được gọi.
    function addVersion(bytes32 documentId, bytes32 newFileHash) external {
        require(newFileHash != bytes32(0), "Invalid file hash");
        Document storage d = documents[documentId];
        require(d.exists, "Document not found");
        require(d.owner == msg.sender, "Only owner");

        uint64 next = uint64(d.versions.length) + 1;
        d.versions.push(Version(next, newFileHash, msg.sender, uint64(block.timestamp)));
    }

    /// @notice So hash của file cần kiểm tra với hash đã ghi của một phiên bản.
    function verifyDocument(
        bytes32 documentId,
        uint64 versionNumber,
        bytes32 candidateHash
    ) external view returns (bool) {
        Document storage d = documents[documentId];
        if (!d.exists || versionNumber == 0 || versionNumber > d.versions.length) {
            return false;
        }
        return d.versions[versionNumber - 1].fileHash == candidateHash;
    }

    /// @notice Thông tin tổng quan của hồ sơ.
    function getDocument(bytes32 documentId)
        external
        view
        returns (
            bool exists,
            address owner,
            uint64 versionCount,
            bytes32 latestFileHash,
            uint64 latestTimestamp
        )
    {
        Document storage d = documents[documentId];
        if (!d.exists) {
            return (false, address(0), 0, bytes32(0), 0);
        }
        Version storage v = d.versions[d.versions.length - 1];
        return (true, d.owner, uint64(d.versions.length), v.fileHash, v.timestamp);
    }

    /// @notice Toàn bộ lịch sử phiên bản của hồ sơ.
    function getVersionHistory(bytes32 documentId) external view returns (Version[] memory) {
        return documents[documentId].versions;
    }
}
