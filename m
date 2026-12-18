Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621347;
	b=vyqW/v5noPH3yvYFpbDSwaI3PUsD5a2++Hi3klsFTvz3fjJjCQDfDOYuTDX883TSHoL2
	 0RRZ1Af/n8Tul2faKMUt5aWdItS+nepUxS32fqsby2D3AIAtjendG9VfQrPEQkkJT5Lss
	 GHMDd2D1Cx+wWFZ5nDuGCHkI/INgtyxVBFrtLdyGa824cWzn0DPw2TkGSmZ1Q/JqQETXt
	 EAGAELYKSiPFTO1Q/ck/OXwVn03lgrqP3drcsLIkQguPZVqk2ORWlVpruHPoap4RLTD0S
	 jOIAdxLF4YfggBxmjmxZHTPmlljfRin8DVuKPvGrVdlzDss5jbzSdBwhXHUomDNbZSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621347;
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
	b=YYZ8NJgFhT6R9EjrXaBNpD8679Huhc9mD8gPg3GVxUerDVMVqHPNzdQdmLgqSqmdN39f
	 HNjm3OyTeH+0Ec7Qw2virt55dMTwpwSQ/faY2LMGVPN6wHb++/aY4hYArS3wpOsdqvrGn
	 +8OcROsC2EzcN7ZrRNHAbR4gEKDLyD/87zUMJzXHuASLpGXAxTbvO0auiTAN6/TZN+kvb
	 Wsl1327oC0Vk9hIlrwnjWlqruQE4eB4KdLJQ7oioVUMLCel6NE/rB2eD87QHZ9le/MsSz
	 SnbTr7gb1l8rrd3TwF/+wmwQmogYw7ulhQgBxTeUtj2+VCZwsNE1Y5dE5Tj/3H2ZpoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XQXTaDhT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.67
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011067.outbound.protection.outlook.com [40.93.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA14606A33C;
	Fri, 18 Dec 2026 19:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DA14606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XQXTaDhT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CEgywHZ2zckwSYR3KLUWglsMGWzuYo1pDXknH8Geeqpo/OGTJar8na8lnjjJ6vMC4KsHQFemt2OpaIz5NLrafOaMoSumN7bWumMGKZ3+s3/j0Wzj5ULWBxyG01f5PoqEU35N2K8fFiDl4krZh2PLXCCmaHInagjWB70Ee38jB3dlFwVivwbGb9utl711/wnD4hfMb+p63NMMMf3cdeAbSr7gTkoUu8+JSK3cxUyrrlGBLOjMDREHboZyYcrHqDp2Kn/osdh9sEC4mVRdw+ylcpdGV+BEBfH7mx9uRSiJDq0xlxJueUamLbqft9YQJByHqJpdsXhk+ng4Yk/jXfqF8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q1rerPWi00pC2tn6L4VIbOCmgM1MoF+jBXxF0aW7iRw=;
 b=RX2Hk6YS8sPNVN1WP5HEavYhLVS8oVT0z/CEY3KQ0Bl7knbNC/yMEGMv3mhOwPpyoueBH1Ey4NDP6D+JonUfvb+ujK6XjH4rgsJUHh/40uQS7gv8dYpA85qjC7FC+DjQfODYJoMpTI1iS7tHBPwJA871nha3B5oVevU7UpzdOMzIX5PeVwqy6EEAyAea1ihWTWrZ9M5FUPoNoWuKDUgKTthX0A4/2eD5PWcz39IMFhCR61Kt6uGUxrPFgkNCxr7hZs3myueJ8llyBeLr4j55CrWVVzE4CHKddXc/6ItxrBIefBqgbk1WhDum5IhXlo1zdmj/fxiK6fFnwRJDPrme6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linaro.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q1rerPWi00pC2tn6L4VIbOCmgM1MoF+jBXxF0aW7iRw=;
 b=XQXTaDhTXykKWvX55EQUgJDurTHIY7mkBGm68r6dijzXleTSS5KVQ7AwJrt19hPBlG68vaj+TiHa4OHHhjYPtFP/fjnYxsL7/ymS4KP2b9z/HiKdCW6w5Ol1nZ6a/EIQqiyOvGwwXrKjk42JmedUgLWqSok4oPWqS7DIpXPiFwk=
Received: from PH8PR07CA0034.namprd07.prod.outlook.com (2603:10b6:510:2cf::15)
 by MW3PR12MB4492.namprd12.prod.outlook.com (2603:10b6:303:57::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 19:15:42 +0000
Received: from PH1PEPF00062F27.namprd02.prod.outlook.com
 (2603:10b6:510:2cf:cafe::71) by PH8PR07CA0034.outlook.office365.com
 (2603:10b6:510:2cf::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 19:15:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH1PEPF00062F27.mail.protection.outlook.com (10.167.243.56) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 19:15:41 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 13:15:40 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 11:15:40 -0800
Received: from xsjblevinsk51.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 13:15:39 -0600
From: Ben Levinsky <ben.levinsky@amd.com>
To: Mathieu Poirier <mathieu.poirier@linaro.org>, Bjorn Andersson
	<andersson@kernel.org>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, <michal.simek@amd.com>,
	<ben.levinsky@amd.com>, <tanmay.shah@amd.com>,
	<linux-remoteproc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v5 1/2] dt-bindings: remoteproc: Add RPMsg resources to AMD BRAM rproc
Date: Fri, 18 Dec 2026 11:15:32 -0800
Message-ID: <20261218191533.2655637-2-ben.levinsky@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218191533.2655637-1-ben.levinsky@amd.com>
References: <20261218191533.2655637-1-ben.levinsky@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F27:EE_|MW3PR12MB4492:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c3add7a-50b1-43d5-2d03-08df5d3b4ea2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|22082099003|10067099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261021135927099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	NNAS0DTi9JIwsBFCd4zKsqBWplw19kE52peRldd5+kYL4dPa8ZRUXct8TM05M+W6tUeFBP84WpWELKelx62B+WXb4lw3JDzB32mxIqCAGPbDBgdKwLAArFHouCIka04gEmRKwwxbZ2FbWcIvuUQu5HzsU2c6BhKJ+sWVwljKvg5H7oYM60tNyvlVVRRhUOsAWgAchh9Ges23Mp3TblbQXpzQtRHfKtmjzppjALQDMNdt+PFf0mbE1ZeWxXIOKJl4y+y803WoKpEAeSlgdCYb9OGKRbCA3CMKSl36e/GuyX5kZt8MMrBFlSEQ8tgodIChbu/Wvahp+ZiwlXTQ1SdVx6G/VNUOI826cB6Md+jaABsBSugaYzyV9xNgr6xVtgSFsd/e0nvbhjcDl9lnasMtQrqr3jufZdI2uLAALFn1ZTvjX5OAdkrhjwg9c4bExk9OPRobgTVZ+IEfWGE1Yl0qOEHCFd4HMsZxzoM2dpdThKhqW35sSjQ0tLuXMqHcLac2j//wl1z6NVpQUoehPlPTLSozi61VogJlUtcwoAYqsE4gKJ6mHESvgAdJF8WeUqBWGc6JGAwa409tbBLDqWdMwlRg+MSlh6Y5Z+Nq3BBHgDrfDFEAZM4UfYQ8mKRjepWNR0MMgYKrLlWWnBXYzmRnHeryTyMzf/8+FUT34Qye7q7tlO813ruP8m5S+EDUX9Hy4FnqqdPLAIekC35BIGx05w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021135927099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	AdNfjnIr43NcQWZVakiz663xGdCuoomi5Bo3QEhDQasLpQgCTR01RRFyvRrcElrOP/rzPUBz2N6RIjDGhzqQiV6tqOI3B4CxaQccyD7v003xFx0/aXDWYOqg0NYX3e3cyxH3jqTjDRhfERaCUXWL6/pNB51v7w4Ke5G0CGJQFJrnHcNyJdzKhd8HSGN+LxTFoaI7MAqbrekAZv/AZfVQlVqXEg+n8fbw3LhM4ilQNJzWWSS7W41GdjEeKodbL59RyBbpHn5/zKmKPKO7B/MFr4kAlbLUB1Q74h3Gw7WjFEa7muYmft0NMOsdusIJSvOgC0t57NIo5H87Nf5E0CkZrLMEP8xGfkOqk+UHwMW+dVAgTFZmOiN0GBdF9gGDDbJgGt2/Fln6CEsFUc8FXhVIy83x8t/bFh2+xyOCWmwLv5l3NsjWVj03yI6DC5GwTX7a
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 19:15:41.2482
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c3add7a-50b1-43d5-2d03-08df5d3b4ea2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH1PEPF00062F27.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4492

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

