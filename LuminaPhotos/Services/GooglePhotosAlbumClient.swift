import Foundation

extension GooglePhotosAPI {
    func createAlbum(name: String, mediaKeys: [String]) async throws -> String {
        let bearerToken = try await getBearerToken()
        
        var protoBody = CreateAlbumRequest()
        protoBody.albumName = name
        protoBody.timestamp = Int64(Date().timeIntervalSince1970)
        protoBody.field3 = 1
        protoBody.items = mediaKeys.map { key in
            var item = CreateAlbumItem()
            var inner = CreateAlbumItemInner()
            inner.mediaKey = key
            item.field1 = inner
            return item
        }
        protoBody.field6 = CreateAlbumEmpty()
        var field7 = CreateAlbumField7()
        field7.field1 = 3
        protoBody.field7 = field7
        
        var deviceInfo = CommitUploadField2Type()
        deviceInfo.model = model
        deviceInfo.make = make
        deviceInfo.androidApiVersion = androidAPIVersion
        protoBody.field8 = deviceInfo
        
        let serializedData = try protoBody.serializedData()
        let data = try await sendProtobufPost(
            url: "https://photosdata-pa.googleapis.com/6439526531001121323/8386163679468898444",
            body: serializedData,
            bearerToken: bearerToken
        )
        let resp = try CreateAlbumResponse(serializedBytes: data)
        guard let albumKey = resp.field1?.albumMediaKey, !albumKey.isEmpty else {
            throw APIError.uploadFailed("No album media key in response")
        }
        return albumKey
    }
    
    func addMediaToAlbum(albumMediaKey: String, mediaKeys: [String]) async throws {
        let bearerToken = try await getBearerToken()
        
        var protoBody = AddMediaToAlbumRequest()
        protoBody.mediaKeys = mediaKeys
        protoBody.albumMediaKey = albumMediaKey
        var field5 = CreateAlbumField7()
        field5.field1 = 2
        protoBody.field5 = field5
        
        var deviceInfo = CommitUploadField2Type()
        deviceInfo.model = model
        deviceInfo.make = make
        deviceInfo.androidApiVersion = androidAPIVersion
        protoBody.field6 = deviceInfo
        protoBody.timestamp = Int64(Date().timeIntervalSince1970)
        
        let serializedData = try protoBody.serializedData()
        _ = try await sendProtobufPost(
            url: "https://photosdata-pa.googleapis.com/6439526531001121323/484917746253879292",
            body: serializedData,
            bearerToken: bearerToken
        )
    }
    
}
