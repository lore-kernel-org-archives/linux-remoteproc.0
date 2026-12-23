Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988054;
	b=z55BWO6ZZdQgGA8zmKNZ8otn5yLFu+7/EMByxS9lczBaRyJjR4EK9RjxWvCvLSVUlbBg
	 +9JfDR3JW/ak7I4fRN+wt8v+wwT9kyIDMU8PyYD+uuULhAsc0/kMd+fCdF1aYhYSH3s0+
	 +dgJisO9Nob/QsS4qnJRDr6hw+1dVxlsrN48S7YimWlA+21dZK0aHH6Favmp/775HabcI
	 3MiWvaI5HyJgNeUU606HrfXlOsw0OBBoU4NpCYrHRhqqH4NSrv1dtPwR1R0+C+EmOebs4
	 1vauzU+i8RFA/a7DcFTwuDRF2Q8ff7G1K8ri5VrL7WFIexkGXRMsmidYkPbzP+xMmHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qujmctlCzvSNKgPzixltXyfkyIaIvIzawfe4roMYoFo=;
	b=jYJv1uU2z3FZmjJEtlhN9ve0b0G7dgldpxXrVLdoaQdQnPx/5sSYU3NM9xaczZ4UO2iL
	 zffbJH3vke8laezOW4CEUe08GOQvSQSTOAr4VLzdgIHNTV81MaqMNcW3Qn/8q10LgdosC
	 1d3Zgdm6cZTgARIb3umRhVH64eyGjm86LR4ykhaAqojHWJ2m6GqJ+qYQrovEsoSdpuUXW
	 rApcy11qgpnZrLhLxkO0uITCWwGQlFpjqbNMfH2FCXxRovgMKyHbNK+0gqtej7CNvHOvt
	 ynSTcWYU1Q0M2wuBJS4rZOP/m0TrZGzCO51quTLIhPBXgDBnnD4L/LKHV9SibRK8pAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QtJvkmjP;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E534B606A31A
	for <linux-remoteproc@vger.kernel.org>; Wed, 23 Dec 2026 01:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E534B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QtJvkmjP
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55abbe80d3so213092966b.3
        for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 17:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797988052; x=1798592852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qujmctlCzvSNKgPzixltXyfkyIaIvIzawfe4roMYoFo=;
        b=QtJvkmjPmU3MKHBmdurVd2I8Bm45axkZIRt/RkhrbF1uYC22ijagEmLKyEbxwovLh4
         vHMPbBF2cPbM9Mfv4VggT/ChuuPbmveKygr94vM4XFW1iYL7zw/qTibrE9MslzqWVgH9
         kF1v4+EGMEmdV7pLSEzamMUfSTVeK+Btb2Fxe43GXCQxxae66nRdbNsXGF4WHOnSHtLu
         CZOBiy8yOkQC3rLwtiaBU6i8TdrCCFVIK9rZNd3u4wI8oqBIq9uZJBzvzWwQoBgVXzwe
         O17N95elJh3NYU0CyEX+Vs1YWEha8ATnirVC8cnthawa3uJ56tGQa1XyKZ9qv3UwAqZO
         rttw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797988052; x=1798592852;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qujmctlCzvSNKgPzixltXyfkyIaIvIzawfe4roMYoFo=;
        b=QZ4eBexNPHgbAMW91rUVnxaV/Zj0CbhiqFBsQYzXTglON2KRZ1F+Ty+//bOHXU90wX
         bPcYGaC9PsuI/AmSiwkxrJiU4q0ZafzQRKYraDo7t3CY60tO8wrqsflGmKwTrJUKWhcj
         A7rUFkSdpf/6qA55JYUUSgzVTTIEhJZUQlaaxaCb/hOIosZDFT+/3TdqvlsfOewfanGw
         qP4P96J1Bqwc1Eu1U1LTgUoJb9Lhml6zV1b7M+6F7zQEmnd7eljzhsVOyYWP0QF9GIWf
         RExDECGAlOaMMu1O0D4T7LX1UyP567tW5GtUqKJ5yowTN8rYkxIRWxQShmeCt6mrTX5N
         JzTg==
X-Forwarded-Encrypted: i=1; AL+hErG64NOOy/JrzQNqkWR37QVHQW5VC6KA3pgG9xz0Rwevc2n7OYbZ1oqBVUWhTdX5KnYvowEA4RSaoYVs34WDThLQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFvPsZRpsYhgdkvoS6IopTWbTCvwMx3JlzbfavS7koXE9df1ZRZ
	kgfTzqumo06odSxNtpQWTYdDJ94RhoWPlR8NdJetiYGaPlowklCkvTR9VuHt6nHjdw==
X-Gm-Gg: AZFdTZdGjIV4Z2N2p/ybU7ruKREYJ3lkJ1BMNgLgQqLZLpjddMo2pmcfuWOCbdxlzSt
	Lns/j/6MovHqh5r5Ba7lJT9JVAw+BDLBbGLGCGBGafrcHfkdQf7LVcPTn8uxw+2+Rmo3HE3wvdL
	XRfnaF6cGjMyotB/PhK3ciNtcE4OF0BJHIKTQocy5wdjSusPQxvrZzAJqx0QGbOIx9ljVZGh0Rm
	HjSOk6WPFyf+5Tj0FXN8zAdpT0xJ5Y3Lv9QEglXrpBjSS+aRAwq5mRTx1vYuTe6AJgagaz3QZFf
	xtcA3JLbc/+se+Ci7qIq7zT63VOs17jOxAF7mi85Z8kJvtSTuBKYyG1C/fhJxNnoPRMF6+AbtK5
	4YNmKcFA1deHcpFrOVJqfC0DnOMmpMyX69aKJGjEfrjg8cLu3iLGwyQE4/xgVXXVizwIpKpWflz
	94lV4BNozIDNq7ggeH2iYpuNR0an8OwfvQ+/BZETdFzut+354nxY1fGBTYEunnbvvjk8QWY3Iaq
	bkGMbLalVICx4WmYe9ciXf0gCiebfUIqpXpN2pswppXFMNqnJFuw2NldCwVzACzB8ESrnCnBro0
	2REV3asUxO534HQRqyp1AoG6eWdTH8TAB6vE/NU0GdZqhLfoIr8uNgeaW0arNvRsaWMUSuLbEyL
	+wPtKZ5+UyyV1WPPJYLrBEPT1kyHpOthoChLccav8SBTAnw6Pw+gAIA1+SV4EafM9t4AnXXBPNZ
	vGNoQhV3cgvRnbJRBwHUsgsL8fHJC/gycafhCrF8/TI6t5Yww3KY82RszY52Qz5SXP9HIO6cI9B
	CbHZWLIxgwaBWdUf8kHwoJ2UxLI5vHD/zd0zrsqxJYxOCCrViX9v8gLSGKYIei8AokgI9fSmYYt
	olaad1QbTRvLA04kn+GNaGu9Xki2EdOg8ZH/cmwtGxus8onpFc4vjqg=
X-Received: by 2002:a17:907:94d1:b0:c59:8903:41e6 with SMTP id a640c23a62f3a-c59ea949ec3mr245680666b.41.1797988039177;
        Tue, 22 Dec 2026 17:07:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm290722066b.1.2026.12.22.17.07.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:07:17 -0800 (PST)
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
Subject: [PATCH v3] dt-bindings: remoteproc: qcom,ipq8074-wcss-pil: convert to DT schema
Date: Wed, 23 Dec 2026 02:07:15 +0100
Message-ID: <20261223010715.2061076-1-julius@bairaktaris.de>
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
schema. The text bindings incorrectly implied that IPQ8074 needs only
one qcom,smem-states entry. This is only true for QCS404. IPQ8074
requires both "stop" and "shutdown".

Signed-off-by: Alexandru Gagniuc <mr.nuke.me@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
[julius: require the resets like the text binding, accept the single
 smem state of QCS404, drop the sentence about an example]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
I resend this for Alexandru, who agreed to it. It was 2/9 of his IPQ9574
series, applied in July and dropped again. The failure that Rob reported
came from the example in 4/9, which uses clock IDs that 3/9 adds, and 3/9
was not applied. This patch passes dt_binding_check on its own.

I used Claude (Anthropic) to help write these patches.

Changes in v3:
- Require the resets, as the text binding does. The driver does not probe
  without them.
- Allow a single smem state. "maxItems: 2" alone also sets the minimum to
  2, which rejects every QCS404 node.
- Drop the sentence about an example that a later patch adds.

v2: https://lore.kernel.org/r/20260109043352.3072933-3-mr.nuke.me@gmail.com
v1: https://lore.kernel.org/r/20251219043425.888585-1-mr.nuke.me@gmail.com

 .../remoteproc/qcom,ipq8074-wcss-pil.yaml     | 161 ++++++++++++++++++
 .../bindings/remoteproc/qcom,q6v5.txt         | 102 -----------
 2 files changed, 161 insertions(+), 102 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml
 delete mode 100644 Documentation/devicetree/bindings/remoteproc/qcom,q6v5.txt

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml
new file mode 100644
index 0000000000000..87073a599aa45
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml
@@ -0,0 +1,161 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/qcom,ipq8074-wcss-pil.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm IPQ WCSS Peripheral Image Loader
+
+maintainers:
+  - Bjorn Andersson <andersson@kernel.org>
+  - Alexandru Gagniuc <mr.nuke.me@gmail.com>
+
+description:
+  The IPQ WCSS peripheral image loader is used to load firmware on the Qualcomm
+  Q6 processor that exposes WiFi-6 devices to the OS via the AHB bus. It is
+  generally used by ath11k to start up the wireless firmware.
+
+properties:
+  compatible:
+    enum:
+      - qcom,ipq8074-wcss-pil
+      - qcom,qcs404-wcss-pil
+
+  reg:
+    maxItems: 2
+
+  reg-names:
+    items:
+      - const: qdsp6
+      - const: rmb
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
+  resets:
+    maxItems: 3
+
+  reset-names:
+    items:
+      - const: wcss_aon_reset
+      - const: wcss_reset
+      - const: wcss_q6_reset
+
+  clocks:
+    maxItems: 10
+
+  clock-names:
+    maxItems: 10
+
+  cx-supply:
+    description:
+      reference to the regulators used for the booting of the Hexagon core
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
+          - description: phandle to TCSR_MUTEX registers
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
+      and devices related to the Modem.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts-extended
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
+        qcom,smem-states:
+          items:
+            - description: Shutdown Q6
+            - description: Stop Q6
+        qcom,smem-state-names:
+          items:
+            - const: shutdown
+            - const: stop
+        clock-names: false
+        clocks: false
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,qcs404-wcss-pil
+    then:
+      properties:
+        qcom,smem-states:
+          maxItems: 1
+        qcom,smem-state-names:
+          items:
+            - const: stop
+        clocks:
+          minItems: 10
+          maxItems: 10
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
+      required:
+        - clocks
+        - clock-names
+        - cx-supply
+
+additionalProperties: false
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

