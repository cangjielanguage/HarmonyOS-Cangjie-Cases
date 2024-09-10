/**
 * Created on 2024/9/9
 */
package customtabbar.model

public class TabBarDataType {
    public TabBarDataType(
        public let id: Int32,
        public let title: String,
        public let selectedIcon: CJResource,
        public let defaultIcon: CJResource
    ) {}
}