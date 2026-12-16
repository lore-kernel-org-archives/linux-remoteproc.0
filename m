Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392246;
	b=RKFPb5lLRwdwR9kcvEkpTep3VFX/raUHfUQqeXvAKXMqhbnWPcLicpWcHphN1osu2pah
	 5naIH+RckAHCiFOx7EpaH7D+7Fn/UVh4AsvsAVrCmoIZeLHanXa3YUXXqqeLtjpdhjjCT
	 D7R2TDvLXGJIprUgirrMSU79Mz3W3eAtWN0xpUhhMa82syBbA95mJguqkFTegak57b4RN
	 Dazpm9iRUCJhKmzp9WtwJB6xR+hfIYIP5M7nXXVnNvmQ8sDMK+jvzXYk+55kdDT3auIHe
	 BcvZCCpgZ2jU05bT50JnBmmqRxwi4k2dEfklX7coibbF9JKOrTHNdBgQJKvps3p5tkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=47T78InI2BHdze+hn12NWKJUnSgg4Kaxd+eD0bQqeIc=;
	b=PyAlgUmiNE5EgQAtOc64F96s8cJibdBCr9xHK7+/hCSEAowSPbvvqK5XG8SUv7P2R8im
	 caLqowSQdP7x0J7pyeihb2cRhDwISfp88mBSpqc2cpflCIlvYVoJnH9Tr0smp2GMVi570
	 CQuhvSO6WnliP4vKOiizeny8PNBY21/K4TVU5LfFgwTDInNNqzN5ahD9+X+zkJq63K9TJ
	 46QFmvfhhuU3CIucZA8rXG9cqq2bHduNuCNxezncI+IPmw9VJWuYrGnbdIckGMWMv9wFO
	 TgN2RRit572UgFfQ91eaOEK/lLnCVW/jvc9DtuqinQYZqHMvlES5TIeisUdi6bOEsgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNzl1AaI;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6A6606A329
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 03:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B6A6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNzl1AaI
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso951041b3a.0
        for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 19:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392245; x=1797997045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47T78InI2BHdze+hn12NWKJUnSgg4Kaxd+eD0bQqeIc=;
        b=WNzl1AaIqfChU+187RIVnIsp27djhGK+Ppqts7fgXPGu+GeneD+cMBqQ3aaboVWb2Z
         /+dv6ZSMM/w601nDCksjL/Srv3gklWJfOjJA+aC1/+wp9V9nXgwTYWgsWP6/lHVVRYmL
         cH6d4TkYtalPM59Sa+XqJdV7Zd2nJw9Am6UybPwgpAJNa5HJCzk589TXStfMfqraoTcy
         dH5KKcRU7mNbweXTGgsrU4wrV7OXkl4VQxAzD1yFdH4mnOj72guqtJYLK2sGUAiC8gcU
         dbkFSFUYqn42gtQsWoyvtNKAbTquGYYxNKADo2HAYl9mGvADtVM27ao4X5hFz9uqc77h
         OZMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392245; x=1797997045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=47T78InI2BHdze+hn12NWKJUnSgg4Kaxd+eD0bQqeIc=;
        b=BRWbas3xWr/95eD/eXj9b4vEA5z4tJQffVPhekq0FA9oEU7Pw8ybzd30pFIGlE1IGt
         jQ8TLUHz8J6YOdVUokEet8IEErf0NLPrFfE+GhpgDUMS3W6zSo8KCE8FbmQWpwjjOIDa
         +ByhvPYwqNdLZjM3y3Ptjbe/oCl0K1KsCUY6zp3gTMBUwnNOXgP86v0vBB5nh40YZW1K
         8yRga/KwIg8LGAAy4VwGmD+3khNjU+ESRZ3Y8hfmADlB65UpRva1BUxHwuuadkY8YN+a
         HkAyrYtVqDjW64vO2+j+RXc6cAztp2Kubaohy1ISpR+i07s0lDl8jESmYXgwVAAvnqJf
         7R5A==
X-Forwarded-Encrypted: i=1; AL+hErEqK+Wyb/AwItGNnJHuYpZNNKF0P59Aa1iRmHKFEe1cfoTdeZKXfML1RIFmXio4OpTvYBDyWP55DwxAwJvaF9iC@vger.kernel.org
X-Gm-Message-State: AB4q+uEv7+5c3VR6N19Kl/kwSzbHerW1Xy+TSjDRdxV3nbPDbVPUQKtJ
	ro74HY13MzhxK4hmD+HS5jpqb+/9T+uHqiLQZmoHxISOIlTFNOTDsWkA
X-Gm-Gg: AZFdTZfh+NVNLVpeDb5pYhZZKwv3orpznoxHRUBW3ScSElog5FEe3i8Owmyriy+ljrL
	DeZVvr5+Mo8d7aLbcFBV4UxYJ6P9GEXzRGCTIg8TojG2JCjrYYS0zeMe3wa14sZtb46LWaCEdKV
	1TR4YKv3kEmeNUSBN5EqOkDajr4YTZRKlF0i0Em/R6e7C/invF2Aa5mcjlmPZ7VeKmC5Y7RMu0s
	K7CpPso2zz28+zmjYzHJAo5Zpi7E9HxiJjfl0faLFCSbujY0KRWwxtCswAS9hbVz9muqbNFVMwK
	bIv9KUeWJI4LMaEhPUj3QAaCkTdt0Gm97MEHHZA9cg2r5ZVULtuTGFxchchyQbp/+CxasUaO2eu
	AdcADWiQOKbzVQsqoHG8IXLZlXHHqDfpbceSOhXYmL8Mx1PAM7flcPnaFD00DaKv9OWfzynl/Wq
	WJrVi9RL1qUjeg1Tn5HxkZBcDaTqPXaFyVZzjAULt0Cn7Wb6daA4cAlJVJZ6xMHMHYVtVFy5P5a
	zrQysH89PD8+ANaQusD7UybS3IQ48LEXoSjmCn7OUz9XrGcD8/8Iv2mmSfflMjxgtQjW/+gjKZc
	ztrZKCPKwTYxvTL2Taw1CF+YbGbwZofqPCSUss3mE3KZRDn2+vlC/Sk11DYqJGBkpD8j
X-Received: by 2002:a05:6a00:9a4:b0:878:34d7:697b with SMTP id d2e1a72fcca58-8f0a3133378mr730347b3a.41.1797392245385;
        Tue, 15 Dec 2026 19:37:25 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm3671472b3a.39.2026.12.15.19.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:37:25 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [RFC PATCH v2 1/3] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
Date: Wed, 16 Dec 2026 09:06:57 +0530
Message-ID: <20261216033659.46486-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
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

The AST2600 Secondary Service Processor executes from a DDR window
configured by the system control unit. The SCU also holds the core's
enable and reset controls. Require the SCU reference because the
processor has no separate register block for those operations.

An enabled processor needs a dedicated DDR reservation and uses the
SWVIC controller for queue notifications. Describe the transport through
mailbox references so the SSP does not own the shared interrupt block.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../remoteproc/aspeed,ast2600-ssp.yaml        | 114 ++++++++++++++++++
 1 file changed, 114 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml

diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
new file mode 100644
index 000000000000..cdef0b55270c
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
@@ -0,0 +1,114 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/aspeed,ast2600-ssp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ASPEED AST2600 Secondary Service Processor
+
+maintainers:
+  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
+
+description:
+  The AST2600 Secondary Service Processor is a Cortex-M3. Its reset,
+  enable and DDR window registers reside in the system control unit.
+  The DDR window maps the reserved memory base to device address zero.
+  The software interrupt controller carries notifications in both
+  directions. The DDR window registers do not describe a protection
+  boundary for untrusted firmware.
+
+properties:
+  compatible:
+    const: aspeed,ast2600-ssp
+
+  memory-region:
+    maxItems: 1
+    description:
+      Dedicated no-map DDR reservation for firmware and data. Both the
+      base and the size must be multiples of 1 MiB.
+
+  mboxes:
+    items:
+      - description: SWVIC doorbell for queue 0.
+      - description: SWVIC doorbell for queue 1.
+
+  mbox-names:
+    items:
+      - const: vq0
+      - const: vq1
+
+  firmware-name:
+    maxItems: 1
+
+  aspeed,scu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Phandle to the AST2600 system control unit.
+
+required:
+  - compatible
+  - aspeed,scu
+
+if:
+  properties:
+    status:
+      not:
+        const: disabled
+then:
+  required:
+    - memory-region
+    - mboxes
+    - mbox-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    reserved-memory {
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges;
+
+        ssp_memory: ssp-memory@99000000 {
+            reg = <0x99000000 0x02000000>;
+            no-map;
+        };
+    };
+
+    syscon: syscon@1e6e2000 {
+        compatible = "aspeed,ast2600-scu", "syscon", "simple-mfd";
+        reg = <0x1e6e2000 0x1000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges = <0x0 0x1e6e2000 0x1000>;
+    };
+
+    swvic: mailbox@1e6c0000 {
+        compatible = "aspeed,ast2600-swvic";
+        reg = <0x1e6c0000 0x80>;
+        interrupts = <GIC_SPI 182 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 183 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 185 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 187 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 188 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 189 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 190 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 191 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 192 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 193 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 194 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 195 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH>;
+        #mbox-cells = <1>;
+    };
+
+    remoteproc {
+        compatible = "aspeed,ast2600-ssp";
+        memory-region = <&ssp_memory>;
+        mboxes = <&swvic 0>, <&swvic 1>;
+        mbox-names = "vq0", "vq1";
+        aspeed,scu = <&syscon>;
+    };
-- 
2.47.3

