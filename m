Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872269;
	b=V21b22xy8vxLIpBsrBhKj1iFeYmm6kygm9g0aoASM7hW5XSLMeTkStUbA5OQ2pir3Qkn
	 q31db//MCZQKZXWxL0qp0DYlozJ7M03ZcwGDlllgaWPn23xWakpaNtb/31nkTjv8KXJxc
	 hbsIF/2HBzQ9N5otwMxYVOUeLGgWuVEbeTHbqezj5ehJKD7itIrO2pvIq+WJswU8ZXf9C
	 k3OjAe0vfo77bQKYg348zTwpExk4FFJhxvhTgr88BBV06CiHzauYlJBLYuZzmeeak6/JL
	 FupI7AYjCihOxMoehPk0G6+pXF7zyE0vEqtvP/6dSobKWHCUBN0uxdWs8K6J4MWIIbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l+KBTC74Uzf6dVwpKWr8R892QpxKxdYz7cf0rKi9fSc=;
	b=wyENfdXmrenLPKWGZkpbBqsP8jax8ByB1Bo0QYvWngDgQiOfU7vu3mdz1HdLCO2vLpyi
	 6LO+ucGDR3bzP4fEVkbdVS6HME4e5I7dbj1PH4EzFn3f3RKsj/VVUJdIyEnvN5hnDYxSN
	 Ub/sLoinyfWBzM+8WfnZcRAaVMQszaEiEBvr+3jFFLtOI+BrBTTEPW60jpnPHCYe/gm1K
	 7kvvehely/KJr+Qn5G97hW9oY0kJWWWW6NjuHMpMUVnNJs78GrBoA26m2v2CmkF4fUFBK
	 AapoE5peKt8QYQ+KW67cfmRUDwyi0L0PVfvkp6GIsVydb9YAB1u07HFszd8nrmIMEMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VnLV/18v";
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3D9606A33E
	for <linux-remoteproc@vger.kernel.org>; Mon, 21 Dec 2026 16:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C3D9606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnLV/18v
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-731aea7597eso213785eaf.1
        for <linux-remoteproc@vger.kernel.org>; Mon, 21 Dec 2026 08:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872268; x=1798477068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l+KBTC74Uzf6dVwpKWr8R892QpxKxdYz7cf0rKi9fSc=;
        b=VnLV/18v+5DsnATpTsdRjHHCGUnIcv3GedjvxC/VBehI5Dv5R662AU0AvsQ3BTaX8z
         c8Qa6FI9MF9S23aEEASHMYpY4Gxm4liXthxGHaGCjgyBA92pKop3PDgTSN+PHbMl+Bfz
         Cu8aCNNcH308xsXVw3uEQ6UVcUy5BF3uo3z84E8B10pFs1K9j3seoOoWFAm04VPDwefw
         mEpmLdfVejgAhjyNa1D5zOiTbNCdJCwFcm9QudkY4IjdEBLVU8mKZ+WL/1p31QNwDaPM
         cKlm8cN+vkXv1bOU0uCR4/1RLr5RkBP8EEw4eFvko3vCJw7glqXzZCc65k61NgspTHWm
         OyQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872268; x=1798477068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l+KBTC74Uzf6dVwpKWr8R892QpxKxdYz7cf0rKi9fSc=;
        b=sy8Y4vXcbwGf5fINci49KtJQAuPHyhDULim3boELVQkTeIECRbyd3/NNjEXyMTu6bI
         o0i95GL8ppZPuiGWSbc0fxQKjBJFsazKlgC0JRYxNStCDn89ZajMfATl3WeWV1H0cYq5
         KRM73owBLailp53kNYfGFm3seH32fgO7s+pebo6GFj/bFPwlHNwKx3wP8fKU3rDbj1AK
         rLVqjYSl9TS8MI/BpgEiLh0o0d2SmC5j7uSiyS8J2imJRUHi7UyxMGlHtYmhYFQ/n2LD
         0ptA41gd9Oo1tMafhY8Y+Xa3ehf6uQosfgdmxPWuD7IP8KQ1a6X2NHyrkI2/Pc0D4jpq
         wzuQ==
X-Forwarded-Encrypted: i=1; AL+hErHcwofgkhV2akP83fBye5QA0rBEqLWHzhwGNCjycQdyPQ9bIzjasFUDNVxKvEG95BMOqzqS/bgXa/lvdZO7AMlf@vger.kernel.org
X-Gm-Message-State: AB4q+uE2oiXe3/iocuTXWY3fISNugv+Hu1lU/QCEY/YCl1wt1vdFX2nF
	FiEu/IqB671zKm+ji/tE7/F3lOwyw+uS7s6b9Tg2C9vX59QoRma2ME9D
X-Gm-Gg: AZFdTZdi8C7jNdwsr8x7EywlzPiwuPbbNsVXumQikJUi/aHx1haPzqEqnyIYAm7K1IO
	ZcCXGvVuGBGMWRppinPADuSQ3kmuqWOnwsZL9HjPCHvPMR89MgUdBKLlynGfW7ipLFid/j6vro+
	kdfJ7mVMOcCYdpLXZSuZDP3O1m0i5lD9/Bj5BHyUKFZBusrVSvg6WbXdHibVCpnEUnNaHug6/fG
	KOC9oTgUzaQie85rWEh8FE4UOY93g3aQ27htGAM3WBUaNXUW7Xd6wAfVcnPIXVjaoRghWARhF7E
	B504tsQuCExIfF55iCSdLN+1bJ9u8yzWopU5lXX9wh5C9SRD7wbbl/HcmLrQ+e9P8scPuXoOjeK
	HPUb4NC0Ng0fldfstSX85gDA5hQZxOdPo+UJyofgKL6wcbE9WaOhb/MfXQI9DQNRxCVK2lvZWyT
	xG9i5/Or5V6E6mGFANl8JENjg7n4laaELyCh/KYPgwdn6hGvXgqx49uc7SmL1gWLQpUoVE7t4Pq
	UCM0Fso8qneP674itUqhks7WMxtWYfWpMdeoucLIZjsbcIKdo5RdnKrqa9GzARH5QjgLkndS/qq
	sKho+sckJHTxNmdeBd16v5SJj7W+g/htAlsKgEvP6abiGvRYLQkRWixwlpvAIdHDkzC7NSL1fQt
	4lTPK4DEpZduMfushqts0QRx5CteXo6vJXg==
X-Received: by 2002:a05:6820:3094:b0:71a:d047:6555 with SMTP id 006d021491bc7-73966109952mr370977eaf.23.1797872267804;
        Mon, 21 Dec 2026 08:57:47 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm5685590eaf.7.2026.12.21.08.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:57:47 -0800 (PST)
From: Tim Michals <tcmichals@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	linux-sunxi@lists.linux.dev,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Tim Michals <tcmichals@gmail.com>
Subject: [PATCH v4 5/7] arm64: dts: allwinner: a523: Add message box and remoteproc nodes
Date: Mon, 21 Dec 2026 10:56:59 -0600
Message-ID: <20261221165702.2096171-6-tcmichals@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221165702.2096171-1-tcmichals@gmail.com>
References: <20261221165702.2096171-1-tcmichals@gmail.com>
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

Add the message box node, with its four register banks, bank clocks
and resets, bank interrupts, and the XuanTie E906 remoteproc node,
with the MCU CCU clocks and resets, the RISC-V and SRAM power domains
and message box channel 9.

The remoteproc node is disabled; a board enables it together with its
firmware name and reserved memory regions.

Signed-off-by: Tim Michals <tcmichals@gmail.com>

---
Changes in v4:
- None

Changes in v3:
- Message box: all four banks with their clocks and resets; the DSP and
  CPUS bank addresses were swapped in v2; remote bank interrupts
  corrected to SPI 181/174/205
- Message box: interrupt-names
- Remoteproc: debug reset, RISC-V and SRAM power domains, one message
  box channel; the message box clock and reset moved to the message box
  node; reg-names sram-a3-0 and sram-a3-1
---
 .../arm64/boot/dts/allwinner/sun55i-a523.dtsi | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index 78e16af38dff..d15349d739b9 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -603,6 +603,31 @@ dma: dma-controller@3002000 {
 			#dma-cells = <1>;
 		};
 
+		msgbox: mailbox@3003000 {
+			compatible = "allwinner,sun55i-a523-msgbox";
+			reg = <0x03003000 0x1000>,
+			      <0x07120000 0x1000>,
+			      <0x07094000 0x1000>,
+			      <0x07136000 0x1000>;
+			reg-names = "arm", "dsp", "cpus", "rv";
+			clocks = <&ccu CLK_BUS_MSGBOX>,
+				 <&mcu_ccu CLK_BUS_MCU_DSP_MSGBOX>,
+				 <&r_ccu CLK_BUS_R_MSGBOX>,
+				 <&mcu_ccu CLK_BUS_MCU_RISCV_MSGBOX>;
+			clock-names = "arm", "dsp", "cpus", "rv";
+			resets = <&ccu RST_BUS_MSGBOX>,
+				 <&mcu_ccu RST_BUS_MCU_DSP_MSGBOX>,
+				 <&r_ccu RST_BUS_R_MSGBOX>,
+				 <&mcu_ccu RST_BUS_MCU_RISCV_MSGBOX>;
+			reset-names = "arm", "dsp", "cpus", "rv";
+			interrupts = <GIC_SPI 0 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 181 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 205 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "arm", "dsp", "cpus", "rv";
+			#mbox-cells = <1>;
+		};
+
 		sid: efuse@3006000 {
 			compatible = "allwinner,sun55i-a523-sid",
 				     "allwinner,sun50i-a64-sid";
@@ -1142,5 +1167,27 @@ npu: npu@7122000 {
 			resets = <&mcu_ccu RST_BUS_MCU_NPU>;
 			power-domains = <&ppu PD_NPU>;
 		};
+
+		rproc: remoteproc@7130000 {
+			compatible = "allwinner,sun55i-a523-rproc";
+			reg = <0x07130000 0x1000>,
+			      <0x07280000 0x40000>,
+			      <0x072c0000 0x40000>,
+			      <0x07010364 0x4>;
+			reg-names = "cfg", "sram-a3-0", "sram-a3-1", "remap";
+			clocks = <&mcu_ccu CLK_BUS_MCU_RISCV_CFG>,
+				 <&mcu_ccu CLK_MCU_RISCV>,
+				 <&mcu_ccu CLK_BUS_MCU_PUBSRAM>;
+			clock-names = "bus", "core", "sram";
+			resets = <&mcu_ccu RST_BUS_MCU_RISCV_CFG>,
+				 <&mcu_ccu RST_BUS_MCU_RISCV_CORE>,
+				 <&mcu_ccu RST_BUS_MCU_PUBSRAM>,
+				 <&mcu_ccu RST_BUS_MCU_RISCV_DEBUG>;
+			reset-names = "cfg", "core", "sram", "debug";
+			power-domains = <&ppu PD_RISCV>, <&ppu PD_SRAM>;
+			power-domain-names = "riscv", "sram";
+			mboxes = <&msgbox 9>;
+			status = "disabled";
+		};
 	};
 };
-- 
2.53.0

