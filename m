Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581469;
	b=BNg8zTAM6/Ga3yc5Em2s1CMQWOwVEpJvWDm1WC0Rqa9cie2lRTBQ6mfaT/UawQurWOey
	 zIV4zl5qtM0rqFsAQ2CioP3R2TWgseZ5p8tCMS/VOnrx1WzNtU+zEJy2IUXjSnhNLItER
	 80MSsA3IMGfIxhsG8DJVwDvc4HI3GdahS07DsIhlyR6I8P8bEv1OfsjBtEUoeJdGtbH7g
	 oY5NJxK6Fq04zP3I8PdWahkWJH8PsYWbVMpOjdQBwGbBFB7l0EBVHnxIbIO8ljlBJKtpg
	 CKmDPUHpQEHsLQ/dQvTSTSt3+94Yx9WQQHSSoUnaezCzRZOanZBXcIeVG+YEidRzkKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dStcbhY+rumd3OvNKAll20rKoWFwQ08aAwWyl88q55Y=;
	b=McztgIPWkn9kgs6XQx3pIc++jQS+7krtDaFuWaJa7JaG95UzK2u1OV7k7ZvQ2li84aTD
	 OhQS3iv64b07tvyorbFEmAhJQfPat+lfNqowVsKZsX+lUCYc7jRZos6NNdJJ9Mukxfduv
	 ZgDFgQBA68vtkpFQ9RkN0ZI8kMYfMcnEnZUSfijPlD7QkLp9mGjR53oxJ1ibXJeyOVU3K
	 DAzj9zSY84n9DimBKMs65TzQeBHdqgurdoG+cZNHCR2LpYvBrWbXkFzcdasxZ1RqaVYt9
	 cgD32vX9NeZYxVKUGxbECPqfBaZm/ndSVAviC3+/xnOY2TO4OfTUN/B8Thr8I0hSgnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVLrXZON;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD8D606A322
	for <linux-remoteproc@vger.kernel.org>; Sun,  6 Dec 2026 18:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD8D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVLrXZON
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso4326688eec.0
        for <linux-remoteproc@vger.kernel.org>; Sun, 06 Dec 2026 10:24:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581468; x=1797186268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dStcbhY+rumd3OvNKAll20rKoWFwQ08aAwWyl88q55Y=;
        b=QVLrXZONXO4GNoGfikrG1UDskklDhRNB9H9tthVP2Pm68Q0tD3crsi2NGIiIhxIMtO
         N+B1ACWF7sgE0/Mt0BWDDc/wd+8KXH6YMWC1Y2RrDVb6wBT7BZdp/61nb+pOtKieEVNp
         8ziUlgLljGu2YR8BiGh/94xvvuqi9wkLTyOG5ltNAN42GAMruRTQNHEz8A0XhyP+PBSC
         zz16GXof+0bwTiuN49CGNcDLkx/nUAJehuOVbx6Ll/lytCDMUhZpp+LSRL05Awdk/e0Y
         lWDCYxOYLNyRdd9bPwfZ/iilOkH5ALSk67Gf1TE0qmbpXyTY6dvfBdXAY3wvxh/egBMO
         UtUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581468; x=1797186268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dStcbhY+rumd3OvNKAll20rKoWFwQ08aAwWyl88q55Y=;
        b=UM6+/knpRoYPXzhYQu7BKmohfU0DE+aernM98mr5JH69b3F4tmyLy6JihzciEQeR5O
         1U0ji5QjVtfd8didEz5QzD6RTpBOnvr7L73YVFhROEsUE+PjyOcnTrTfuxAArzkMtaYD
         ld5rQjUY5qq/QOstOMdcRhGnmUEKRsTXh5nipU8nHLDyksaI5h2j/1ZhaNQkKPkq/Xp3
         svQZsdPeMrQv/mQuQT9wzCukUpeUSxcsODMIcbVMCEtkLDnS1yewVXT/esr5CbVjYrR/
         /UDfp3x4ZNOS8cbs7lsHbcWhAdZc2b1mm111zJ3YnBzi2Xn5rwWj73BGqAkCvw4ypts0
         270g==
X-Gm-Message-State: AB4q+uHjeUbIcHLWbFhBbbvBpkkDfRjmqkweW2k3xAhH7ksR0dZ0vHVT
	a+DfE87cehMG9QL8/10F9t6a3EEvLTwqCYSBFTbNOL2t3EUvbM35gZM8dvtvvg==
X-Gm-Gg: AZFdTZcT7+2UxUibjXIxl8wjrIdWUYZOM6+ptE3RK1bZppTwQIWuzcGTn2aieWiAuAj
	ALP3uT+lM74nb+Kk9juN+1nC8BSTSQsAl4lF9sua+7g4HU7l4n8yCDedZVE+IXtQdLEqHEDrpYr
	mQDhyUyWEbYSkSdSVVUN9QH5EjdlrS7C5UEKIiB+p7SdOkjANO9kW0GGYOyA6dO/n47xJP6IwZy
	G8UIBhrXR7lUTowR89+mGlWwMAUTxwNz4BrOyys0DYn0s3FjWOtoj/X7dvmKmE/z8QejesUIXTm
	GqLM3TCn6d/ZekohtsTS6r8aXYIaPu8HFAJfPA08dLnXKbv44+a8ZqU+2swoOKXOW+r94UIyOUF
	eUpN+poRm29Jx5fXEzWrQfQQPCbXxKP1l9PVPHWLzJG2NXv32EAdPMyZde6NzHhs0UfaL9r+TIz
	bfA55/B3wb85Wl+dCjyb2+5i0k6xJGM9NeXUoEmqj942B0r42u6lTqPX+ZU0quDfKF9bj8R6UJw
	Z1T1PVeQXkb3rh+9iCzOfc+jk6pTpzxanFC4D59DacBKDLLoieNW7Oh4T4yVWRDMvLNYkBdycI9
	ySuCY7z0ZUb717eXT8GP+BxmDU2Zyx0B7+Ac6vA+AYJk2Tg=
X-Received: by 2002:a05:7300:f281:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38751fe26f1mr7595499eec.1.1796581468031;
        Sun, 06 Dec 2026 10:24:28 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:27 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 2/6] ARM: dts: aspeed: Add ASRock Rack B650D4U BMC
Date: Sun,  6 Dec 2026 23:53:00 +0530
Message-ID: <20261206182304.105150-3-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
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

Add the device tree for the ASRock Rack B650D4U BMC, which is
based on the ASPEED AST2600 SoC.

Describe the BMC memory, SPI NOR flash layout, UART console,
GPIO line names, video framebuffer memory, I2C EEPROM, and MAC0
connected to an RTL8211F Ethernet PHY.

Use the EEPROM on I2C7 as the NVMEM provider for the MAC0 address.

Configure MAC0 to use the RTL8211F in RGMII-ID mode.

Reviewed-by: Andrew Lunn <andrew@lunn.ch> # MAC0 and MDIO nodes only
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 arch/arm/boot/dts/aspeed/Makefile             |   1 +
 .../dts/aspeed/aspeed-bmc-asrock-b650d4u.dts  | 135 ++++++++++++++++++
 2 files changed, 136 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts

diff --git a/arch/arm/boot/dts/aspeed/Makefile b/arch/arm/boot/dts/aspeed/Makefile
index 6b68671f9379..b109491d5c8f 100644
--- a/arch/arm/boot/dts/aspeed/Makefile
+++ b/arch/arm/boot/dts/aspeed/Makefile
@@ -10,6 +10,7 @@ dtb-$(CONFIG_ARCH_ASPEED) += \
 	aspeed-bmc-ampere-mtmitchell.dtb \
 	aspeed-bmc-arm-stardragon4800-rep2.dtb \
 	aspeed-bmc-asrock-altrad8.dtb \
+	aspeed-bmc-asrock-b650d4u.dtb \
 	aspeed-bmc-asrock-e3c246d4i.dtb \
 	aspeed-bmc-asrock-e3c256d4i.dtb \
 	aspeed-bmc-asrock-paul-ipmi-card.dtb \
diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts
new file mode 100644
index 000000000000..a4e384588a54
--- /dev/null
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts
@@ -0,0 +1,135 @@
+// SPDX-License-Identifier: GPL-2.0
+/dts-v1/;
+
+#include "aspeed-g6.dtsi"
+
+/ {
+	compatible = "asrock,b650d4u-bmc", "aspeed,ast2600";
+	model = "ASRock Rack B650D4U BMC";
+
+	aliases {
+		serial0 = &uart5;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		reg = <0x80000000 0x20000000>;
+	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		gfx_memory: framebuffer {
+			compatible = "shared-dma-pool";
+			alignment = <0x01000000>;
+			reusable;
+			size = <0x01000000>;
+		};
+	};
+};
+
+&fmc {
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		label = "bmc";
+		spi-max-frequency = <50000000>;
+		spi-rx-bus-width = <4>;
+		m25p,fast-read;
+
+		status = "okay";
+
+#include "openbmc-flash-layout-64.dtsi"
+	};
+};
+
+&gfx {
+	memory-region = <&gfx_memory>;
+
+	status = "okay";
+};
+
+&gpio0 {
+	gpio-line-names =
+		/* A0-A7 */	"","","","","","","","",
+		/* B0-B7 */	"","","","","","","","",
+		/* C0-C7 */	"","","","","","","","",
+		/* D0-D7 */	"","","","","","","","",
+		/* E0-E7 */	"","","","","","","","",
+		/* F0-F7 */	"","","","","","","","",
+		/* G0-G7 */	"","","","","","","","",
+		/* H0-H7 */	"","","","","","","","",
+		/* I0-I7 */	"","","","","","","","",
+		/* J0-J7 */	"","","","","","","","",
+		/* K0-K7 */	"","","","","","","","",
+		/* L0-L7 */	"","","","","","","","",
+		/* M0-M7 */	"","","","","","","","",
+		/* N0-N7 */	"","","","","","","","",
+		/* O0-O7 */	"","","","","","","","",
+		/* P0-P7 */	"button-reset-n","control-reset-n",
+		"button-power-n","control-power-n",
+		"button-nmi-n","control-nmi-n",
+		"","",
+		/* Q0-Q7 */	"","","","","","","","",
+		/* R0-R7 */	"","","","","","","","",
+		/* S0-S7 */	"","","","","","","","",
+		/* T0-T7 */	"","","","","","","","",
+		/* U0-U7 */	"","","","","","","","",
+		/* V0-V7 */	"","","","","","","","",
+		/* W0-W7 */	"","","","","","","","",
+		/* X0-X7 */	"","","","","","","","",
+		/* Y0-Y7 */	"","","","","","","","",
+		/* Z0-Z7 */	"","","","","","","","";
+};
+
+&i2c7 {
+	status = "okay";
+
+	eeprom@57 {
+		compatible = "atmel,24c128";
+		reg = <0x57>;
+		pagesize = <16>;
+
+		nvmem-layout {
+			compatible = "fixed-layout";
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			eth0_macaddress: macaddress@3f80 {
+				reg = <0x3f80 6>;
+			};
+		};
+	};
+};
+
+&mac0 {
+	nvmem-cells = <&eth0_macaddress>;
+	nvmem-cell-names = "mac-address";
+	phy-handle = <&ethphy0>;
+	phy-mode = "rgmii-id";
+	pinctrl-0 = <&pinctrl_rgmii1_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&mdio0 {
+	status = "okay";
+
+	ethphy0: ethernet-phy@0 {
+		compatible = "ethernet-phy-ieee802.3-c22";
+		reg = <0>;
+	};
+};
+
+&uart5 {
+	status = "okay";
+};
-- 
2.47.3

