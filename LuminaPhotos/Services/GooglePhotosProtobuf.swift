import Foundation
import SwiftProtobuf

struct GetUploadToken: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "GetUploadToken"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var f1: Int64 = 0
    var f2: Int64 = 0
    var f3: Int64 = 0
    var f4: Int64 = 0
    var fileSizeBytes: Int64 = 0
    init() {}
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {}
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if f1 != 0 { try visitor.visitSingularInt64Field(value: f1, fieldNumber: 1) }
        if f2 != 0 { try visitor.visitSingularInt64Field(value: f2, fieldNumber: 2) }
        if f3 != 0 { try visitor.visitSingularInt64Field(value: f3, fieldNumber: 3) }
        if f4 != 0 { try visitor.visitSingularInt64Field(value: f4, fieldNumber: 4) }
        if fileSizeBytes != 0 { try visitor.visitSingularInt64Field(value: fileSizeBytes, fieldNumber: 5) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct HashCheck: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "HashCheck"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var field1: HashCheckField1Type?
    init() {}
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {}
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if let v = field1 { try visitor.visitSingularMessageField(value: v, fieldNumber: 1) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct HashCheckField1Type: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "HashCheckField1Type"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var field1: HashCheckField1TypeField1Type?
    var field2: HashCheckField1TypeField2Type?
    init() {}
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {}
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if let v = field1 { try visitor.visitSingularMessageField(value: v, fieldNumber: 1) }
        if let v = field2 { try visitor.visitSingularMessageField(value: v, fieldNumber: 2) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct HashCheckField1TypeField1Type: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "HashCheckField1TypeField1Type"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var sha1Hash: Data = Data()
    init() {}
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {}
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if !sha1Hash.isEmpty { try visitor.visitSingularBytesField(value: sha1Hash, fieldNumber: 1) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct HashCheckField1TypeField2Type: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "HashCheckField1TypeField2Type"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    init() {}
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {}
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct RemoteMatches: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "RemoteMatches"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var field1: RemoteMatchesField1Type?
    
    var mediaKey: String {
        return field1?.field2?.field2?.mediaKey ?? ""
    }
    
    init() {}
    init(serializedBytes data: Data) throws {
        self.init()
        try merge(serializedBytes: data)
    }
    
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {
        while let fieldNumber = try decoder.nextFieldNumber() {
            switch fieldNumber {
            case 1: try decoder.decodeSingularMessageField(value: &field1)
            default: break
            }
        }
    }
    
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if let v = field1 { try visitor.visitSingularMessageField(value: v, fieldNumber: 1) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct RemoteMatchesField1Type: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "RemoteMatchesField1Type"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var field2: RemoteMatchesField1TypeField2Type?
    init() {}
    
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {
        while let fieldNumber = try decoder.nextFieldNumber() {
            switch fieldNumber {
            case 2: try decoder.decodeSingularMessageField(value: &field2)
            default: break
            }
        }
    }
    
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if let v = field2 { try visitor.visitSingularMessageField(value: v, fieldNumber: 2) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct RemoteMatchesField1TypeField2Type: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "RemoteMatchesField1TypeField2Type"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var field2: RemoteMatchesField1TypeField2TypeField2Type?
    init() {}
    
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {
        while let fieldNumber = try decoder.nextFieldNumber() {
            switch fieldNumber {
            case 2: try decoder.decodeSingularMessageField(value: &field2)
            default: break
            }
        }
    }
    
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if let v = field2 { try visitor.visitSingularMessageField(value: v, fieldNumber: 2) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct RemoteMatchesField1TypeField2TypeField2Type: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "RemoteMatchesField1TypeField2TypeField2Type"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var mediaKey: String = ""
    init() {}
    
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {
        while let fieldNumber = try decoder.nextFieldNumber() {
            switch fieldNumber {
            case 1: try decoder.decodeSingularStringField(value: &mediaKey)
            default: break
            }
        }
    }
    
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if !mediaKey.isEmpty { try visitor.visitSingularStringField(value: mediaKey, fieldNumber: 1) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

// MARK: - Album Protobuf Models

struct CreateAlbumRequest: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "CreateAlbumRequest"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var albumName: String = ""
    var timestamp: Int64 = 0
    var field3: Int32 = 0
    var items: [CreateAlbumItem] = []
    var field6: CreateAlbumEmpty?
    var field7: CreateAlbumField7?
    var field8: CommitUploadField2Type?
    
    init() {}
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {
        while let fieldNumber = try decoder.nextFieldNumber() {
            switch fieldNumber {
            case 1: try decoder.decodeSingularStringField(value: &albumName)
            case 2: try decoder.decodeSingularInt64Field(value: &timestamp)
            case 3: try decoder.decodeSingularInt32Field(value: &field3)
            case 4: try decoder.decodeRepeatedMessageField(value: &items)
            case 6: try decoder.decodeSingularMessageField(value: &field6)
            case 7: try decoder.decodeSingularMessageField(value: &field7)
            case 8: try decoder.decodeSingularMessageField(value: &field8)
            default: break
            }
        }
    }
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if !albumName.isEmpty { try visitor.visitSingularStringField(value: albumName, fieldNumber: 1) }
        if timestamp != 0 { try visitor.visitSingularInt64Field(value: timestamp, fieldNumber: 2) }
        if field3 != 0 { try visitor.visitSingularInt32Field(value: field3, fieldNumber: 3) }
        if !items.isEmpty { try visitor.visitRepeatedMessageField(value: items, fieldNumber: 4) }
        if let v = field6 { try visitor.visitSingularMessageField(value: v, fieldNumber: 6) }
        if let v = field7 { try visitor.visitSingularMessageField(value: v, fieldNumber: 7) }
        if let v = field8 { try visitor.visitSingularMessageField(value: v, fieldNumber: 8) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct CreateAlbumItem: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "CreateAlbumItem"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var field1: CreateAlbumItemInner?
    init() {}
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {
        while let _ = try decoder.nextFieldNumber() {}
    }
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if let v = field1 { try visitor.visitSingularMessageField(value: v, fieldNumber: 1) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct CreateAlbumItemInner: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "CreateAlbumItemInner"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var mediaKey: String = ""
    init() {}
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {
        while let fieldNumber = try decoder.nextFieldNumber() {
            if fieldNumber == 1 { try decoder.decodeSingularStringField(value: &mediaKey) }
        }
    }
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if !mediaKey.isEmpty { try visitor.visitSingularStringField(value: mediaKey, fieldNumber: 1) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct CreateAlbumEmpty: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "CreateAlbumEmpty"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    init() {}
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {
        while let _ = try decoder.nextFieldNumber() {}
    }
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct CreateAlbumField7: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "CreateAlbumField7"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var field1: Int32 = 0
    init() {}
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {
        while let fieldNumber = try decoder.nextFieldNumber() {
            if fieldNumber == 1 { try decoder.decodeSingularInt32Field(value: &field1) }
        }
    }
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if field1 != 0 { try visitor.visitSingularInt32Field(value: field1, fieldNumber: 1) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct CreateAlbumResponse: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "CreateAlbumResponse"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var field1: CreateAlbumResponseField1?
    init() {}
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {
        while let fieldNumber = try decoder.nextFieldNumber() {
            if fieldNumber == 1 { try decoder.decodeSingularMessageField(value: &field1) }
        }
    }
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if let v = field1 { try visitor.visitSingularMessageField(value: v, fieldNumber: 1) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct CreateAlbumResponseField1: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "CreateAlbumResponseField1"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var albumMediaKey: String = ""
    init() {}
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {
        while let fieldNumber = try decoder.nextFieldNumber() {
            if fieldNumber == 1 { try decoder.decodeSingularStringField(value: &albumMediaKey) }
        }
    }
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if !albumMediaKey.isEmpty { try visitor.visitSingularStringField(value: albumMediaKey, fieldNumber: 1) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct AddMediaToAlbumRequest: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "AddMediaToAlbumRequest"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var mediaKeys: [String] = []
    var albumMediaKey: String = ""
    var field5: CreateAlbumField7?
    var field6: CommitUploadField2Type?
    var timestamp: Int64 = 0
    
    init() {}
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {
        while let _ = try decoder.nextFieldNumber() {}
    }
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if !mediaKeys.isEmpty { try visitor.visitRepeatedStringField(value: mediaKeys, fieldNumber: 1) }
        if !albumMediaKey.isEmpty { try visitor.visitSingularStringField(value: albumMediaKey, fieldNumber: 2) }
        if let v = field5 { try visitor.visitSingularMessageField(value: v, fieldNumber: 5) }
        if let v = field6 { try visitor.visitSingularMessageField(value: v, fieldNumber: 6) }
        if timestamp != 0 { try visitor.visitSingularInt64Field(value: timestamp, fieldNumber: 7) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct CommitToken: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "CommitToken"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var field1: Int64 = 0
    var field2: Data = Data()
    
    init() {}
    init(serializedBytes data: Data) throws {
        self.init()
        try merge(serializedBytes: data)
    }
    
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {
        while let fieldNumber = try decoder.nextFieldNumber() {
            switch fieldNumber {
            case 1: try decoder.decodeSingularInt64Field(value: &field1)
            case 2: try decoder.decodeSingularBytesField(value: &field2)
            default: break
            }
        }
    }
    
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if field1 != 0 { try visitor.visitSingularInt64Field(value: field1, fieldNumber: 1) }
        if !field2.isEmpty { try visitor.visitSingularBytesField(value: field2, fieldNumber: 2) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct CommitUpload: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "CommitUpload"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var field1: CommitUploadField1Type?
    var field2: CommitUploadField2Type?
    var field3: Data = Data()
    init() {}
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {}
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if let v = field1 { try visitor.visitSingularMessageField(value: v, fieldNumber: 1) }
        if let v = field2 { try visitor.visitSingularMessageField(value: v, fieldNumber: 2) }
        if !field3.isEmpty { try visitor.visitSingularBytesField(value: field3, fieldNumber: 3) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct CommitUploadField1Type: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "CommitUploadField1Type"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var field1: CommitUploadField1TypeField1Type?
    var fileName: String = ""
    var sha1Hash: Data = Data()
    var field4: CommitUploadField1TypeField4Type?
    var quality: Int64 = 0
    var field10: Int64 = 0
    init() {}
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {}
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if let v = field1 { try visitor.visitSingularMessageField(value: v, fieldNumber: 1) }
        if !fileName.isEmpty { try visitor.visitSingularStringField(value: fileName, fieldNumber: 2) }
        if !sha1Hash.isEmpty { try visitor.visitSingularBytesField(value: sha1Hash, fieldNumber: 3) }
        if let v = field4 { try visitor.visitSingularMessageField(value: v, fieldNumber: 4) }
        if quality != 0 { try visitor.visitSingularInt64Field(value: quality, fieldNumber: 7) }
        if field10 != 0 { try visitor.visitSingularInt64Field(value: field10, fieldNumber: 10) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct CommitUploadField1TypeField1Type: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "CommitUploadField1TypeField1Type"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var field1: Int64 = 0
    var field2: Data = Data()
    init() {}
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {}
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if field1 != 0 { try visitor.visitSingularInt64Field(value: field1, fieldNumber: 1) }
        if !field2.isEmpty { try visitor.visitSingularBytesField(value: field2, fieldNumber: 2) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct CommitUploadField1TypeField4Type: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "CommitUploadField1TypeField4Type"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var fileLastModifiedTimestamp: Int64 = 0
    var field2: Int64 = 0
    init() {}
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {}
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if fileLastModifiedTimestamp != 0 { try visitor.visitSingularInt64Field(value: fileLastModifiedTimestamp, fieldNumber: 1) }
        if field2 != 0 { try visitor.visitSingularInt64Field(value: field2, fieldNumber: 2) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct CommitUploadField2Type: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "CommitUploadField2Type"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var model: String = ""
    var make: String = ""
    var androidApiVersion: Int64 = 0
    init() {}
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {}
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if !model.isEmpty { try visitor.visitSingularStringField(value: model, fieldNumber: 3) }
        if !make.isEmpty { try visitor.visitSingularStringField(value: make, fieldNumber: 4) }
        if androidApiVersion != 0 { try visitor.visitSingularInt64Field(value: androidApiVersion, fieldNumber: 5) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct CommitUploadResponse: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "CommitUploadResponse"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var field1: CommitUploadResponseField1?
    
    init() {}
    init(serializedBytes data: Data) throws {
        self.init()
        try merge(serializedBytes: data)
    }
    
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {
        while let fieldNumber = try decoder.nextFieldNumber() {
            switch fieldNumber {
            case 1: try decoder.decodeSingularMessageField(value: &field1)
            default: break
            }
        }
    }
    
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if let v = field1 { try visitor.visitSingularMessageField(value: v, fieldNumber: 1) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct CommitUploadResponseField1: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "CommitUploadResponseField1"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var field3: CommitUploadResponseField1Field3?
    
    init() {}
    
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {
        while let fieldNumber = try decoder.nextFieldNumber() {
            switch fieldNumber {
            case 3: try decoder.decodeSingularMessageField(value: &field3)
            default: break
            }
        }
    }
    
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if let v = field3 { try visitor.visitSingularMessageField(value: v, fieldNumber: 3) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

struct CommitUploadResponseField1Field3: SwiftProtobuf.Message, Equatable {
    static let protoMessageName = "CommitUploadResponseField1Field3"
    var unknownFields = SwiftProtobuf.UnknownStorage()
    var mediaKey: String = ""
    
    init() {}
    
    mutating func decodeMessage<D: SwiftProtobuf.Decoder>(decoder: inout D) throws {
        while let fieldNumber = try decoder.nextFieldNumber() {
            switch fieldNumber {
            case 1: try decoder.decodeSingularStringField(value: &mediaKey)
            default: break
            }
        }
    }
    
    func traverse<V: SwiftProtobuf.Visitor>(visitor: inout V) throws {
        if !mediaKey.isEmpty { try visitor.visitSingularStringField(value: mediaKey, fieldNumber: 1) }
        try unknownFields.traverse(visitor: &visitor)
    }
    func isEqualTo(message: any SwiftProtobuf.Message) -> Bool { (message as? Self) == self }
}

