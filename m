Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872264;
	b=JLrHGEuL54LPfOcOlfT/H+DFzGy2MxOD5pN16eWsarqGO0s3FrfWZ6nWrfGbeezK6AyF
	 BVg6GtOYCwkhSIhUHFKf/jxd1bWNDTMRMM1qjNJD7Xn7IhOxomjdValo51CvAlbIp86Ur
	 xjbHAgPYO9LzOFRcEEB/R87iSLpwRvSeYbSNHymM0aW54d/mDmmGYvjV9BcPNgWOj6ctu
	 T0M4d6tG8G0OCr99sAkEh7lK805qQYc0GCHtNGcKomLJcqRki90bYqvm9vl0FxMPREpKu
	 nKxjeLGU7VXzhw5EPRZcPFNqbWYcV4m0K2b7bwlaF9A54OPifMOyMGNhak80m0pChqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+ihcRcF5rY8PERCQ1lvMVGuD5PWVdeDYRCIoF6g1x0E=;
	b=Ytk+l7KIeDsXP15mi68GzIr+8ym0fSh5fZpo0N7aeUAaS/qYO62HOVyTHd6YOadnSz5Y
	 LXFk+/SV8JCku2sctj9PnW5mJMRQ56En27DSoMTjX+elZN/6Prz1RWBNrkyDk5IOGCkLV
	 p8ap8U3p0YNoX0zgrva5+8F1WQcsZOCa3y8yHTDctql6QjPs+esLNEJ0DqmPbYMjUit8j
	 wXgkKci7vY9NwWU0HVXthqjSc2arq25MIwSMNwehd7NZqUxWFhP/qEgePSwB3OVfpoJZn
	 S2YVPVr/xLfXI+/MVucQQEB6vl1Lb0EkW1KS3d+QT6fDHSPpX+hXKWI0EGSnu8XSnmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dB2SJV0a;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1CF606A687
	for <linux-remoteproc@vger.kernel.org>; Mon, 21 Dec 2026 16:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F1CF606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dB2SJV0a
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-721a72788bcso1524394eaf.1
        for <linux-remoteproc@vger.kernel.org>; Mon, 21 Dec 2026 08:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872261; x=1798477061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ihcRcF5rY8PERCQ1lvMVGuD5PWVdeDYRCIoF6g1x0E=;
        b=dB2SJV0aKky1koYcRCwOS3RD4ckN8pZYf2GXAG80YWhhDV8u4/Ri/Z3/oHxZVr+2Nz
         pUNOODyYpC3ERTc15xegdnGdzwrTMD5E1hSXcRQcAIrhnns3/1ezdXeDQrtBjC6+r4/P
         IUyTydITDuO8AhkXffg28zWwozMtN33M27RyhzS3Gnr1zCv5G6T8UHaz8+b0ryku41XG
         M9IJfEFGflituD5mRD8/IPjLVjLW7DYDUBMzpeqSlFAIuGw1MKTW3giiN3gj0eWdmUbQ
         CB5mbXWfTX9N/3LKvynjY8LMr6SvGfJj5mW/7RGk0rtydhmhX9PTwRZCJoc+7cm8vbbp
         vpZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872261; x=1798477061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ihcRcF5rY8PERCQ1lvMVGuD5PWVdeDYRCIoF6g1x0E=;
        b=R9ENigOyPxBOeA77QzTvFNKPbIo03CjXlmMbKvYArHHdqzVbFOxQGOWtOeaDdgG+IH
         yMqSkB2t4GOSouLShzdIShlvJx5UqPr7qKQwqV14sUjJaOsP/ETclJoiz1K/IgXQFKnT
         eybGFctVCh3bfv/8wOAkuji3b2/aTkX9nBabqGgX7kDP1p0ykD7v+NlVZnX45Ra6GXO0
         CLorLrnYKA7rqrzhe+66tqCwn5lzDW1USTlsFC/tiXiQNnB2cLh3IVP+pJMKro1mHH+h
         ToZNjhuYk45kVwvcXt7CQXsUZCod95wUPgxqB5XkxfUvRYrXZeZhNUMRQ+7vRbaCwB5S
         igdQ==
X-Forwarded-Encrypted: i=1; AL+hErHDgDRZvT6Hb2RdqKf5X/vpvODH9je+bSclVQr/QRTHfOOA0HWAHSeXP8E7J7XQCT7K9hc5r1GVI1VxRCJs8z+B@vger.kernel.org
X-Gm-Message-State: AB4q+uEV882Pr4jBA9rBWvxEs86IYPKJCde+/llLbTVkJKLID/ICp2i7
	IDH8LdNl1fM5MUFG56S6dbrssmGoaEgb23UWi5rnz0OkCLV69AwTJ7n7f3TySCVN
X-Gm-Gg: AZFdTZdv80SsZHXcOr1K0iidDI2WbXe44Uco0JNMK9EuHqlyjWs82qO1aW/u5WT5KZz
	ggzhgcmPPwHJqobwbB0QKfzFj8XtGebqa0TMcFJ4QgJF3VfDeKAWf51SvVthUu9zmg+gJWNTiMQ
	vPYxmQjcxQkHNesBa0V5aaL0iC3hmWrAKLmQ9DakClWt/BjbV7Jp6VHJThlp0tg5khe0cr4G0RG
	+T0Wt42oTPMbIgYVDUVaqsictY1dyip26ZHYMUZnxJH+DYbCL7RKqJWcOPBIUYqvUC+GwnIyVa4
	vk8V7vEPc9NwOV8Y16L660xgKomz8O+OoqFf+euD2E3ZXnpOA7QcfdiSLqxOLSA9DjbK0XajG62
	I1CY1cGpWL+WBTkwp4RM8dfVaI29KhXSq79H6Mg5a+jHeGRZl2qBEk3egTPNsRLKwXjDf2v1Z39
	m48ionP958YDFGUdljRej0NmqJqkpEN0B6+gCDEBrMagpxNv3WlVoFSXIToAX7NkGwx1dY0V7+B
	zHZS+2095UeZMP6HyX3BYYPpwTvP5UeTy2OQAW+rcoDJwJFRF/HeSKEjRN2YHtcOsQdDbnVDUcU
	1g0R3Ip58D2trScmG/yfpXoSXGgxVapCo/DFWpjjnoqW92geRguHmXV7VUB7UnHhXiUKUdWZSn+
	/iu3iUTpfpwE7
X-Received: by 2002:a05:6820:1356:b0:721:7aa6:b09b with SMTP id 006d021491bc7-72ee187ed33mr5557397eaf.61.1797872261448;
        Mon, 21 Dec 2026 08:57:41 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm5685590eaf.7.2026.12.21.08.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:57:41 -0800 (PST)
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
Subject: [PATCH v4 1/7] dt-bindings: mailbox: Add Allwinner A523 message box
Date: Mon, 21 Dec 2026 10:56:55 -0600
Message-ID: <20261221165702.2096171-2-tcmichals@gmail.com>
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

The Allwinner A523, A527 and T527 (sun55i) message box connects the
Cortex-A55 host with the HiFi4 DSP, the CPUS power management core and
the XuanTie E906 RISC-V core. Each processor has its own register bank.
A sender writes a message into the receiving processor's bank, and a
channel has an 8-entry FIFO in each direction.

The host bank has 12 channels, four for each remote processor. The
binding lists all four banks, since the host writes to and reads the
FIFO status of the remote banks, and lists the bank interrupts in the
same order: the host bank read interrupt and the write interrupts of
the three remote banks, which every A523 has. Each bank has its own bus
clock and reset, and an unclocked bank drops writes, so all four are
described.

Signed-off-by: Tim Michals <tcmichals@gmail.com>

---
Changes in v4:
- Drop allwinner,tx-done-irq: it only chose how the driver detects TX
  done, on hardware every A523 has (Krzysztof, Sashiko)
- The description covers only the hardware: the text on how the host
  side uses the banks and the channels it exposes is removed

Changes in v3:
- One compatible, allwinner,sun55i-a523-msgbox: the A523, A527 and T527
  are the same die; the A733 entry is dropped
- reg, clocks and resets list all four banks in a fixed order, with
  clock-names and reset-names: every bank has its own bus clock and
  reset
- interrupts and interrupt-names are a fixed list (arm, dsp, cpus, rv),
  all four required: every A523 has the four lines, and
  allwinner,tx-done-irq only selects how TX done is detected. This
  answers the v1 question of how an interrupt can be optional; no
  free-form text (Krzysztof)
- Remote bank interrupts in the example corrected to SPI 181/174/205
  (T527 manual, Table 2-15; checked on the board)
- reg: the DSP and CPUS bank addresses were swapped in v2
  (0x07120000 is the DSP bank, 0x07094000 the CPUS bank)
- Add allwinner,tx-done-irq
- Description rewritten to describe the hardware; "schema" dropped from
  the subject (Krzysztof)
- Samuel Holland dropped from the maintainers
---
 .../mailbox/allwinner,sun55i-a523-msgbox.yaml | 136 ++++++++++++++++++
 1 file changed, 136 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml

diff --git a/Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml b/Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml
new file mode 100644
index 000000000000..f661f701394f
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml
@@ -0,0 +1,136 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mailbox/allwinner,sun55i-a523-msgbox.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A523 Message Box
+
+maintainers:
+  - Tim Michals <tcmichals@gmail.com>
+
+description:
+  The message box on the Allwinner A523, A527 and T527 (sun55i) SoCs links
+  four processors - the Cortex-A55 cluster, the HiFi4 DSP, the CPUS power
+  management core and the XuanTie E906 RISC-V core. Each processor has its
+  own register bank holding 8-entry receive FIFOs, four for each of the
+  other three processors, and a sender writes into the receiver's bank.
+  Each bank has its own bus clock and reset, and writes to a bank whose
+  clock is off are lost. A bank's read interrupt goes to the processor that
+  owns it; its write interrupt, raised while the FIFO has room, goes to the
+  sender on a separate line.
+
+properties:
+  compatible:
+    const: allwinner,sun55i-a523-msgbox
+
+  reg:
+    items:
+      - description: Cortex-A55 host bank
+      - description: HiFi4 DSP bank
+      - description: CPUS bank
+      - description: XuanTie RISC-V bank
+
+  reg-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  clocks:
+    items:
+      - description: Cortex-A55 host bank bus clock
+      - description: HiFi4 DSP bank bus clock
+      - description: CPUS bank bus clock
+      - description: XuanTie RISC-V bank bus clock
+
+  clock-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  resets:
+    items:
+      - description: Cortex-A55 host bank reset
+      - description: HiFi4 DSP bank reset
+      - description: CPUS bank reset
+      - description: XuanTie RISC-V bank reset
+
+  reset-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  interrupts:
+    items:
+      - description: Cortex-A55 bank read interrupt, messages for the host
+      - description: HiFi4 DSP bank write interrupt for the host
+      - description: CPUS bank write interrupt for the host
+      - description: XuanTie RISC-V bank write interrupt for the host
+
+  interrupt-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  '#mbox-cells':
+    const: 1
+    description:
+      Host channel number. Channels 0-3 reach the CPUS, 4-7 the DSP and
+      8-11 the RISC-V core.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - interrupts
+  - interrupt-names
+  - '#mbox-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/sun55i-a523-ccu.h>
+    #include <dt-bindings/clock/sun55i-a523-mcu-ccu.h>
+    #include <dt-bindings/clock/sun55i-a523-r-ccu.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/sun55i-a523-ccu.h>
+    #include <dt-bindings/reset/sun55i-a523-mcu-ccu.h>
+    #include <dt-bindings/reset/sun55i-a523-r-ccu.h>
+
+    mailbox@3003000 {
+        compatible = "allwinner,sun55i-a523-msgbox";
+        reg = <0x03003000 0x1000>,
+              <0x07120000 0x1000>,
+              <0x07094000 0x1000>,
+              <0x07136000 0x1000>;
+        reg-names = "arm", "dsp", "cpus", "rv";
+        clocks = <&ccu CLK_BUS_MSGBOX>,
+                 <&mcu_ccu CLK_BUS_MCU_DSP_MSGBOX>,
+                 <&r_ccu CLK_BUS_R_MSGBOX>,
+                 <&mcu_ccu CLK_BUS_MCU_RISCV_MSGBOX>;
+        clock-names = "arm", "dsp", "cpus", "rv";
+        resets = <&ccu RST_BUS_MSGBOX>,
+                 <&mcu_ccu RST_BUS_MCU_DSP_MSGBOX>,
+                 <&r_ccu RST_BUS_R_MSGBOX>,
+                 <&mcu_ccu RST_BUS_MCU_RISCV_MSGBOX>;
+        reset-names = "arm", "dsp", "cpus", "rv";
+        interrupts = <GIC_SPI 0 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 181 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 205 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "arm", "dsp", "cpus", "rv";
+        #mbox-cells = <1>;
+    };
-- 
2.53.0

