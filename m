Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463748;
	b=qbzlkUUn74IqBG8SPg9Uw0zGkPtShU2XI5kRh8oFs/D2ZyDw+81AY7uFJmBAnmvKHdgc
	 zYF7rS0m3gQFjOq6ZOtE+oGn7KSvpkv8zl3P8ZXkWDhXFPz3KS7YoSazaVYM2W8C++YEB
	 vLd3ktoeAXvoMzD6H4EpA6ATFOurmS9v/Ua1K24EgepTmPE35BL/T5DQ4Pv2BF0ab7V/2
	 mUVRVX663O5h/ziGu0R1RIma1Qszub43T+ehWY3QhiH69V/t/tkmk/1mHoScDIFpQptSD
	 Aq8OoLX5gXvQaSGhDmHa4C0CuSKjBuwqUCrOr0MV7XiJnCMB6Gi/2I1d9Lj/YNslUyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KW5Tr4XNBNL8DmF4YX7VhXEaQj1HMuLMqASNtZbKXn4=;
	b=yyQIkNf1j3XTJy+HW6Y+FjXuZmKuGchGoSKNweYKuN6iQ7OUVhWw+FDlx2FxsrjpgwkO
	 klD9uLNRd3mp07dV3AnTkMkLrxm0Se78cdRPDU5Lt7QoW4gzLH/dvBwWjY5X9q78dhCBW
	 u3nXj0kSCLNdN5ey8jjw3abN6/DSayWwl/DA1gaED4gS+ZEkJ+VvNRPucrsVzZD8jM2Df
	 dvTvWwHbQ77O+1y6qQ3Wp64khMSXAYnqNIgM3x9BinwmP07stT8Xz6VUdg+WIXjJhTBHe
	 T5spAnNS7/8C2Z1pV6nLwuLOIFoyLoRRexeGoZ4SIJZ8qOsKXNox7KVgpNU+Vg7sAKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wJXkCyET;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F6D60A5BE9
	for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 13:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F6D60A5BE9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wJXkCyET
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5552e47aa3so700540566b.3
        for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 05:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463747; x=1799068547; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KW5Tr4XNBNL8DmF4YX7VhXEaQj1HMuLMqASNtZbKXn4=;
        b=wJXkCyETk5miaSWLMxXIkvJ5rqAGb4BafSVuf/9+ORij3r07TRgyZzJLYlGYCKUlf2
         Rl3iNezKvxPStedvBnocs0x74f9Qfz8AFc0RZWFJ3AX5rFu7mLQyipBEwTEPyzlEsR8l
         nGxlJ8cgr45tTDSKK6tRS4FX5EO2MdiIFzWoGROKSWTviATaig9FEqdd1ouBvqH5eWlr
         LKP2elc4zYN7GBDYczP6hu3WPS7t4K4Nok6cB7Gj2uIpdCHUZSGyvl+wIH3/zKTBVFCT
         sdfgxiDx31fB65+BZSIRgYJIrj43rIMrv0wlbODC6grqCisdFSmefrL+m53v1Da+iUDK
         Y6Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463747; x=1799068547;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KW5Tr4XNBNL8DmF4YX7VhXEaQj1HMuLMqASNtZbKXn4=;
        b=uhJLUrflwPyulcrA4HFOkWwiRXe6LemMNzMCrvYdrd+DpG713WG8RO1HypUwgaxSMy
         tlMXC+MehP4clC4zRaI18CLd/DPh0CHSUstHjS/BRa4gPm2UyAGYNL2szB9qYlnA8pGl
         dVGyn/eHm/JO/osmq/l6otTmNsuKm6FN4ILJeiPioxTzYkTo1bHI7JAODQuZRcPELEKc
         443FunfK4EACjYBAw+cOky+QYcxtGruPjKu1yF0GiuaIEnsF9YEjpttQ5ki0v19mqVme
         QEmHeW9WquNAz7BsFw4LDygaM7yQHygm9WFTmzNdGPvVyi+W8m44Fi6ZFQT/MAE7qkxF
         eNkg==
X-Forwarded-Encrypted: i=1; AL+hErF4yeIRW1m5qCp6XirOYR80iMRx+PmA0DkBOC5XNPPABPVlldcQ3iWFRJUgXV3X02pFru2T827vDilcERkefcZB@vger.kernel.org
X-Gm-Message-State: AB4q+uHslkfgY2HS6iK4SXdmNUW4f/ZmKaFILG+KFtoCZvWSQHJIKjRa
	aodocU3tMF3Zf2usTcMiPy01EKZ1ezaGBPM7CzPrCWXoev3hoIw4xWFN9Y+1XUjLXQ==
X-Gm-Gg: AZFdTZfM7Exy0J1RcoR3zs4iKmcG7SaVPsy8jG4+CmAwjrEmgp8YjnrybzBDxCdZnQL
	g7v3G/z2tPDzNir9sRvprwMNdCGQPGecEWliIJSUf1zTlupLyTm5Ulg5U+ZT1rpGEX8TTSaMOJ1
	GTg90o5nyn+qeid3QwjaiOX4F1wLcrNFLgtXytuYLmYzgcdltTg9TkjDgQ3IEqc4XmxOmj1L2E+
	VM75bTRresNDBTbgQIo9HAFdzXuOBs3Ujyy49cchYBMdQ+Pr2HavgKrdtGsaYgaGinn2mbzDUMn
	ZKzZ2zGtgrGmO9IjFZ4lmsFIn6QyPRD4GeCTQmPugUDAfJkgJFcZjpgMiMTtbRrYEcdF/PwRoSq
	RLIa5I6xXzejVB6IzgYCxul5tliWMwHDm3Jiqob80Y0tRD3BB30eXefyCJEjRSKD66J+fDda2+2
	BK4L+nAM9VIAoov56/SxujGtR3G1opJDXDzx7ChnLp4WEVJP4r3+/jsWaLMUHh7+l3XEHeRlecZ
	cmYT4HfVRVHYznw60WmXGJWPFQBXv5srNEkjRRSz1p6ia6KRWx42ApOeLHXdjBdULwztlvt2CTe
	5cv6xtCWP7pRveT7Ugd+b+Z3BMec6OhoKqjTnWATv9Z8ZyFN63caENxeetO8VkxxxzXypJ5BFCH
	5a8kEnn5OflO1BXCiRtoVRlifLlBFVab8LMZpQHVC+XW0KAo1708bXjVos8tJZnc54TlaTMh9wG
	hGIPSfZp1SLrzc6Jmy99XSschwDe6gkKxSAPG6dBBivoDhvQnUrYYgfejKJxS6LXD6psyewUDi6
	1yCgu85h4axpRQgxMC3Mr4HSlDqgFgAjnMf3FFYv9aOy4g6tb2Yw2+ac3ez1b9hi8BLdc+ltuXa
	SF7oTUqrvGemU4QF7I6hDKgqFe6J2HXx/9Kh3i713TIG4uOyDnHTdBgGqm7wZkA=
X-Received: by 2002:a17:906:4fc7:b0:c55:66c3:72 with SMTP id a640c23a62f3a-c59ea801db1mr1254413466b.11.1798463746743;
        Mon, 28 Dec 2026 05:15:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm761881066b.44.2026.12.28.05.15.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:46 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexandru Gagniuc <mr.nuke.me@gmail.com>,
	linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] dt-bindings: remoteproc: qcom,ipq8074-wcss-pil: convert to DT schema
Date: Mon, 28 Dec 2026 14:15:44 +0100
Message-ID: <20261228131600.pil-v4-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

From: Alexandru Gagniuc <mr.nuke.me@gmail.com>

Convert the QCS404 and IPQ WCSS Peripheral Image Loader bindings to DT
schema.

The text describes the registers, resets and smem states of both SoCs as
the same. IPQ8074 nodes have two smem states, "shutdown" and "stop", and
QCS404 has only "stop". The driver uses the "rmb" registers and
wcss_aon_reset only on IPQ8074.

"q6dsp" and the second "gcc_abhs_cbcr" in the text are mistakes: the
driver asks for "qdsp6" and for ten different clocks. smd-edge is dropped
because the driver only adds a glink edge.

The example is based on the node that ipq6018.dtsi had while it used this
compatible.

Signed-off-by: Alexandru Gagniuc <mr.nuke.me@gmail.com>
[julius: describe registers and resets per SoC, require interrupts and
 resets, allow a single smem state, reject cx-supply on IPQ8074, correct
 the descriptions, add the example]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
I resend this for Alexandru, who agreed to it. It was 2/9 of his IPQ9574
series, applied in July and dropped again. The failure that Rob reported
came from the example in 4/9, which uses clock IDs that 3/9 adds, and 3/9
was not applied. This patch passes dt_binding_check on its own.

I used Claude (Anthropic) to help write these patches.

Changes in v4, the first six from Sashiko's review of v3:
- One register block and two resets on QCS404. v3 rejected such a node.
- Require interrupts instead of interrupts-extended, which allows both
  (Krzysztof as well).
- Reject cx-supply on IPQ8074.
- qcom,halt-regs points to the TCSR syscon, not to TCSR_MUTEX.
- Put the clocks before the interrupts.
- Add an example.
- Title and descriptions cover QCS404, glink-edge has
  "unevaluatedProperties: false".
- Name the differences to the text binding in the commit message.
- Drop Krzysztof's Reviewed-by, the schema changed too much.

v3: https://lore.kernel.org/r/20261223010715.2061076-1-julius@bairaktaris.de
v2: https://lore.kernel.org/r/20260109043352.3072933-3-mr.nuke.me@gmail.com
v1: https://lore.kernel.org/r/20251219043425.888585-1-mr.nuke.me@gmail.com

 .../remoteproc/qcom,ipq8074-wcss-pil.yaml     | 221 ++++++++++++++++++
 .../bindings/remoteproc/qcom,q6v5.txt         | 102 --------
 2 files changed, 221 insertions(+), 102 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml
 delete mode 100644 Documentation/devicetree/bindings/remoteproc/qcom,q6v5.txt

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml
new file mode 100644
index 0000000000000..2a48809bf0d53
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml
@@ -0,0 +1,221 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/qcom,ipq8074-wcss-pil.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm WCSS Peripheral Image Loader
+
+maintainers:
+  - Bjorn Andersson <andersson@kernel.org>
+  - Alexandru Gagniuc <mr.nuke.me@gmail.com>
+
+description:
+  Loads and boots the firmware of the Hexagon core in the Wi-Fi subsystem (WCSS)
+  of Qualcomm IPQ and QCS404 SoCs.
+
+properties:
+  compatible:
+    enum:
+      - qcom,ipq8074-wcss-pil
+      - qcom,qcs404-wcss-pil
+
+  reg:
+    minItems: 1
+    maxItems: 2
+
+  reg-names:
+    minItems: 1
+    items:
+      - const: qdsp6
+      - const: rmb
+
+  clocks:
+    maxItems: 10
+
+  clock-names:
+    maxItems: 10
+
+  interrupts:
+    maxItems: 5
+
+  interrupt-names:
+    items:
+      - const: wdog
+      - const: fatal
+      - const: ready
+      - const: handover
+      - const: stop-ack
+
+  cx-supply:
+    description:
+      reference to the regulators used for the booting of the Hexagon core
+
+  resets:
+    minItems: 2
+    maxItems: 3
+
+  reset-names:
+    minItems: 2
+    maxItems: 3
+
+  memory-region:
+    maxItems: 1
+
+  qcom,halt-regs:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    description:
+      A phandle reference to a syscon representing TCSR followed by the three
+      offsets within syscon for q6, wcss and nc halt registers.
+    items:
+      - items:
+          - description: phandle to TCSR syscon region
+          - description: offset to the Q6 halt register
+          - description: offset to the wcss halt register
+          - description: offset to the nc halt register
+
+  qcom,smem-states:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    minItems: 1
+    maxItems: 2
+    description: States used by the AP to signal the remote processor
+
+  qcom,smem-state-names:
+    minItems: 1
+    maxItems: 2
+    description:
+      Names of the states used by the AP to signal the remote processor
+
+  glink-edge:
+    $ref: /schemas/remoteproc/qcom,glink-edge.yaml#
+    description:
+      Qualcomm G-Link subnode which represents communication edge, channels
+      and devices related to the WCSS.
+    unevaluatedProperties: false
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - interrupt-names
+  - resets
+  - reset-names
+  - memory-region
+  - qcom,halt-regs
+  - qcom,smem-states
+  - qcom,smem-state-names
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,ipq8074-wcss-pil
+    then:
+      properties:
+        reg:
+          minItems: 2
+        reg-names:
+          minItems: 2
+        clocks: false
+        clock-names: false
+        cx-supply: false
+        resets:
+          minItems: 3
+        reset-names:
+          items:
+            - const: wcss_aon_reset
+            - const: wcss_reset
+            - const: wcss_q6_reset
+        qcom,smem-states:
+          items:
+            - description: Shutdown Q6
+            - description: Stop Q6
+        qcom,smem-state-names:
+          items:
+            - const: shutdown
+            - const: stop
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,qcs404-wcss-pil
+    then:
+      properties:
+        reg:
+          maxItems: 1
+        reg-names:
+          maxItems: 1
+        clock-names:
+          items:
+            - const: xo
+            - const: gcc_abhs_cbcr
+            - const: gcc_axim_cbcr
+            - const: lcc_ahbfabric_cbc
+            - const: tcsr_lcc_cbc
+            - const: lcc_abhs_cbc
+            - const: lcc_tcm_slave_cbc
+            - const: lcc_abhm_cbc
+            - const: lcc_axim_cbc
+            - const: lcc_bcr_sleep
+        resets:
+          maxItems: 2
+        reset-names:
+          items:
+            - const: wcss_reset
+            - const: wcss_q6_reset
+        qcom,smem-states:
+          maxItems: 1
+        qcom,smem-state-names:
+          items:
+            - const: stop
+      required:
+        - clocks
+        - clock-names
+        - cx-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/qcom,gcc-ipq6018.h>
+
+    remoteproc@cd00000 {
+        compatible = "qcom,ipq8074-wcss-pil";
+        reg = <0x0cd00000 0x4040>,
+              <0x004ab000 0x20>;
+        reg-names = "qdsp6", "rmb";
+
+        interrupts-extended = <&intc GIC_SPI 325 IRQ_TYPE_EDGE_RISING>,
+                              <&wcss_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+                              <&wcss_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
+                              <&wcss_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
+                              <&wcss_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
+        interrupt-names = "wdog", "fatal", "ready",
+                          "handover", "stop-ack";
+
+        resets = <&gcc GCC_WCSSAON_RESET>,
+                 <&gcc GCC_WCSS_BCR>,
+                 <&gcc GCC_WCSS_Q6_BCR>;
+        reset-names = "wcss_aon_reset", "wcss_reset", "wcss_q6_reset";
+
+        memory-region = <&q6_region>;
+
+        qcom,halt-regs = <&tcsr_q6 0xa000 0xd000 0x0>;
+
+        qcom,smem-states = <&wcss_smp2p_out 0>,
+                           <&wcss_smp2p_out 1>;
+        qcom,smem-state-names = "shutdown", "stop";
+
+        glink-edge {
+            interrupts = <GIC_SPI 321 IRQ_TYPE_EDGE_RISING>;
+            mboxes = <&apcs_glb 8>;
+            label = "rtr";
+            qcom,remote-pid = <1>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,q6v5.txt b/Documentation/devicetree/bindings/remoteproc/qcom,q6v5.txt
deleted file mode 100644
index 573a88b606773..0000000000000
--- a/Documentation/devicetree/bindings/remoteproc/qcom,q6v5.txt
+++ /dev/null
@@ -1,102 +0,0 @@
-Qualcomm Hexagon Peripheral Image Loader
-
-This document defines the binding for a component that loads and boots firmware
-on the Qualcomm Hexagon core.
-
-- compatible:
-	Usage: required
-	Value type: <string>
-	Definition: must be one of:
-		    "qcom,ipq8074-wcss-pil"
-		    "qcom,qcs404-wcss-pil"
-
-- reg:
-	Usage: required
-	Value type: <prop-encoded-array>
-	Definition: must specify the base address and size of the qdsp6 and
-		    rmb register blocks
-
-- reg-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: must be "q6dsp" and "rmb"
-
-- interrupts-extended:
-	Usage: required
-	Value type: <prop-encoded-array>
-	Definition: reference to the interrupts that match interrupt-names
-
-- interrupt-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: must be "wdog", "fatal", "ready", "handover", "stop-ack"
-
-- clocks:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the clocks that match clock-names
-
-- clock-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: The clocks needed depend on the compatible string:
-	qcom,ipq8074-wcss-pil:
-		    no clock names required
-	qcom,qcs404-wcss-pil:
-		    must be "xo", "gcc_abhs_cbcr", "gcc_abhs_cbcr",
-		    "gcc_axim_cbcr", "lcc_ahbfabric_cbc", "tcsr_lcc_cbc",
-		    "lcc_abhs_cbc", "lcc_tcm_slave_cbc", "lcc_abhm_cbc",
-		    "lcc_axim_cbc", "lcc_bcr_sleep"
-
-- resets:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the list of 3 reset-controllers for the
-		    wcss sub-system
-
-- reset-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: must be "wcss_aon_reset", "wcss_reset", "wcss_q6_reset"
-		    for the wcss sub-system
-
-- memory-region:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to wcss reserved-memory region.
-
-For the compatible string below the following supplies are required:
-  "qcom,qcs404-wcss-pil"
-- cx-supply:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the regulators to be held on behalf of the
-		    booting of the Hexagon core
-
-- qcom,smem-states:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the smem state for requesting the Hexagon to
-		    shut down
-
-- qcom,smem-state-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: must be "stop"
-
-- qcom,halt-regs:
-	Usage: required
-	Value type: <prop-encoded-array>
-	Definition: a phandle reference to a syscon representing TCSR followed
-		    by the three offsets within syscon for q6, wcss and nc
-		    halt registers.
-
-- memory-region:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the reserved-memory for the region
-
-The Hexagon node may also have an subnode named either "smd-edge" or
-"glink-edge" that describes the communication edge, channels and devices
-related to the Hexagon.  See ../soc/qcom/qcom,smd.yaml and
-../soc/qcom/qcom,glink.txt for details on how to describe these.

base-commit: 7ad834322f1d5d4dc923aa6399346b4bfaab19a9
-- 
2.53.0

