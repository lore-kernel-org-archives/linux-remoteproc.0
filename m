Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320660;
	b=3CPvIDx26u0dtBXX3ZJ11FahGgy8rLNsjW3KExokoA/s9cDP163sbfd3sqqvNQZ4IJJ4
	 0ZLhF9tX6JnY06kwMVpLx/MblOXM+Qc6mmdOybX2bGIxw+cpEyiI9nEMiZ8C7wimAnPBf
	 78Sy3NXaHhNJY+tcjmLQXYyq/XFQ7QZ1dFfqHkK0KWMLNaIAgt+x8qdwucOPR9LMfWbxF
	 bTvXNPmlacwfTm3ZaOYRRj558XvVJhsXUfDQ8HfdX/z+tgJOgpaZJwif4M6VDQRR6rFLN
	 yFU0KFAWMd3vOqSETug9iZmo6G6srRaV+Fm7nLzE1TmM9IPJ26I6TiK4NWUAi7oSsOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320660;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Q1rerPWi00pC2tn6L4VIbOCmgM1MoF+jBXxF0aW7iRw=;
	b=Bi19GRynkGIfwgEu+FHwWW4d06TU6k3SaR8bSp/BhHy0EbdcVowXRLWPKi2nCwuir306
	 o/ERIf7CkSFzmJMB4bLHL4CE+T6npZEbmDK9KqvQmAOg+AOEJmZL0dwW8XndqPc4bsMlV
	 d1O7bTOcmEa8JxO/lba5jCf1D2HID/Im7g1BKMPVFcj4LiSukhJ6BTK+7EJ5Er2LXBN7Y
	 LJoraEUUT8EzRwHfbO/p8tHKj0Ik4d0kPEBvCe2N/h9PLIR55Q4Rz0vEOtmkp/6QXTIw6
	 gpNdhUv5kUMPdHreA7UVLCBX+RP+vVpFppiq2vXBrh1d1k6vIymTK4gc70xuGmxRfyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=v785N79H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.2
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010002.outbound.protection.outlook.com [52.101.61.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC641606A683;
	Thu,  3 Dec 2026 17:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC641606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=v785N79H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qZDPK6iodb/B0b9IHWVKqgj1ngnScYa51DU6rmx2DsmrILCnr+qdqmH1kjMqXC0ql1VQAUK/+hGsKViRMWzi24krR4Iac/q3KV+aTrM4i8jlGfUnwrKbTBJR+3KLcbwYuBPj2rQ8n+Oq/g7kLhimK0jcN/vOIivaIqWZTmQiHHVqDuvQ6BRKapN/ksaM51IOeZvtttyPTLYSYc8R02T4kqkQSj4+F6zeOaAkiOJ7RfzkAT6DQSxhU/1QgrWGVtU81iGL41qoO6ssk5cH+yCsYZVGb9l/xiKW9LvRiVrQs5Y/TDQVSUGQ4Cktb891d1cs0f4a2KxPgtPeG94oQZXH0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q1rerPWi00pC2tn6L4VIbOCmgM1MoF+jBXxF0aW7iRw=;
 b=CxBfdd+M6K4RwiL76YHRijjvTXzqCQ6QvPaNRd7F+pJoNmS8bZWdXoNVJPWF/FC1N44x4+PnM6SNqXMlfbsPqJY8HFlsxahOXbM9V4gFww+qVEPQX0NdygelRRwKIXCnolD8jR9Ec69aZkdNnTU84JFNQBLVOAJ1McI7uaNnfgq0KaVvoefLEFtQLJW5DRdH3QcTo0w3Mcffam2+wkVoMZRXRJcjSdBMPah3BL6jKDj0uhBzAWXFlHFa1x1DnWopwzVPANpUbgwrytcWwGR9/bxlZb+0dyBDtsuyhLr+5UWuzHBTVq/LiWf5YmOzkp5dZkmhHMD1ksfLPbcoGz+iYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linaro.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q1rerPWi00pC2tn6L4VIbOCmgM1MoF+jBXxF0aW7iRw=;
 b=v785N79H0UGuALa7IiCSdu3Qq3ezviEZAAruXhHJepMB5phwOXZed6oiU2rHl9p7H6nUQF/S4wd/laJNes188wp8BziteYxlG4tykNJF53P1Vg003FubnZHG3F+LOPcldqNp9zT+hOmmNGyk2OHNX7Hn2zRXj3e3nk+1D2bQMeg=
Received: from CH2PR12CA0016.namprd12.prod.outlook.com (2603:10b6:610:57::26)
 by SJ5PPF0170DF9F2.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::985) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.615.8; Thu, 3 Dec 2026
 17:57:36 +0000
Received: from CH01EPF000BE94D.namprd02.prod.outlook.com
 (2603:10b6:610:57:cafe::88) by CH2PR12CA0016.outlook.office365.com
 (2603:10b6:610:57::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.9 via Frontend Transport; Thu, 3
 Dec 2026 17:57:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH01EPF000BE94D.mail.protection.outlook.com (10.167.244.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:57:36 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 11:57:35 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 11:57:35 -0600
Received: from xsjblevinsk51.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 11:57:34 -0600
From: Ben Levinsky <ben.levinsky@amd.com>
To: Mathieu Poirier <mathieu.poirier@linaro.org>, Bjorn Andersson
	<andersson@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>
CC: <michal.simek@amd.com>, <tanmay.shah@amd.com>, <ben.levinsky@amd.com>,
	<linux-remoteproc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v4 3/4] dt-bindings: remoteproc: Add RPMsg resources to AMD BRAM rproc
Date: Thu, 3 Dec 2026 09:57:30 -0800
Message-ID: <20261203175731.661503-4-ben.levinsky@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203175731.661503-1-ben.levinsky@amd.com>
References: <20261203175731.661503-1-ben.levinsky@amd.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE94D:EE_|SJ5PPF0170DF9F2:EE_
X-MS-Office365-Filtering-Correlation-Id: 199bd1bf-a63d-4519-282d-08df5166e9e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|7416014|23010399003|376014|1800799024|82310400026|261026121527099003|56012099006|261022105027099003|261102123227099003|261021121427099003|11063799006|261021135927099003|261028144727099003|261026140227099003|261009223027099003|22082099003|18002099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	WeiUiDgqDpsN30u8GGHTD58AihBur5TEFl2ByttsPTbQJOW5TnXxJWtW4N2N9yn2Y+csfyxQo2NRj7JM44X8Q7sO4xlqOmW4aFd7qg6yQSZHf0c6inWQvwRZvYQ8wAgCL0dgDDtUdan1biFx7E60lRXQagOz1qaH79lHSMhCnvLSpwhCRnfj0hnPkWYjPtewo7uY0TnEylCcj7QNZYYv7lCz0GQKKUQ7KSv2vJ3LgemPaPphcqqeGymI9znJdvAlAY7PHiaphIOdTEjsP989FIfxP7GXp9tyDUAjvmXp6Ef+/ByCs3U7wq2iAg2FvFgIZJPxMiG8OvJu1Pj8THijva8pTGP/L+S/gGgIukSh1SVaae2/nJNDgSVb/nD8r6XOxb2vQ2RMhQVD0abybHedsE0Vf5wxRDxXD1uinP52OZYecA9YsWO7Dap92V25AANw1rbxw+Ns0MPnhm/wR4XfdpqaYbObp5dw3YI3uNBK7PJBfoXr7kN9DL94EYuFYJPatOXqdbaRjr4WnmPHL92NZzFu6eRazw3ZWOqFQRN5vz58sBzo+n7+sKVZo+jAPy0R+/nO4ALyR0cfSXevdKgl1TpmZAEwID69vs5xY2Fyum14iUgMmeGqq+k/Hy4JXL8qPwgzQ1cbgMYf5LAuR63MYvEP2aY/ZpWz4Z2+Wnr7E/9ijxL6pXwV9hCRGRisonhggkUMdtoo/5AwAmtCUXipAg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(23010399003)(376014)(1800799024)(82310400026)(261026121527099003)(56012099006)(261022105027099003)(261102123227099003)(261021121427099003)(11063799006)(261021135927099003)(261028144727099003)(261026140227099003)(261009223027099003)(22082099003)(18002099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	obS5uD5OPcuMwgaIAx3SRwrkxgFTrcghussPg10F0EVpgBjl5oG5N6kXjegrVxQ/eWJAgmUbrpAccmaVSQhwX2ZJ5C7Quu/BJXjtMmVwBJtwfE457wra8w5P1F6+SfBkeOvs4hHYPNDH1M8tVhL8CAFJB/ZC+qQyVcGyhua8X1bQ8b/lxUB3OzQEWCUwQhsCEP/dccLU9LRkDi6OT7XjUAu/7ddhU9jQqrBFlupF264UfLk5DOAyuuBjzw8Q2z4ual9qNSJuianoRbuG4O8aO3Ps04Zv1xTEUL3OXbc/aJSXurkvQjjpU2ipagq4EkLKvgxFXBi101Vcgu+teTLSepULzf9a+FCDYVlTb2Y5IpDjVXFd9dRRV8KZ78nibUoNjDjt2o3Jm8yMnG5XO8hJPkLtNUeLZVpST+t3pb7+O5Qn1HYVbPlVH+41I5WjVlKW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:57:36.1967
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 199bd1bf-a63d-4519-282d-08df5166e9e5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE94D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0170DF9F2

Add optional mailbox channels and reserved memory regions to support
RPMsg communication with the remote processor.  The memory regions hold
the vrings and the RPMsg buffer pool.

Signed-off-by: Ben Levinsky <ben.levinsky@amd.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/remoteproc/amd,bram-rproc.yaml   | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/amd,bram-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/amd,bram-rproc.yaml
index c0359f447ea8..462bd4be087d 100644
--- a/Documentation/devicetree/bindings/remoteproc/amd,bram-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/amd,bram-rproc.yaml
@@ -84,6 +84,23 @@ properties:
     description:
       GPIO specifier controlling the soft-core reset input.
 
+  mboxes:
+    maxItems: 2
+
+  mbox-names:
+    items:
+      - const: tx
+      - const: rx
+
+  memory-region:
+    maxItems: 3
+
+  memory-region-names:
+    items:
+      - const: vdev0vring0
+      - const: vdev0vring1
+      - const: vdev0buffer
+
 required:
   - compatible
   - reg
@@ -101,5 +118,9 @@ examples:
       clocks = <&pl_clk>;
       firmware-name = "firmware.elf";
       reset-gpios = <&gpio0 0 GPIO_ACTIVE_LOW>;
+      mboxes = <&mbv_mbox0 0>, <&mbv_mbox0 1>;
+      mbox-names = "tx", "rx";
+      memory-region = <&mbv_vring0>, <&mbv_vring1>, <&mbv_vdev0buffer>;
+      memory-region-names = "vdev0vring0", "vdev0vring1", "vdev0buffer";
     };
 ...
-- 
2.34.1

