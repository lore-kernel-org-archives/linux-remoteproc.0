Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581475;
	b=YIf3fQIfMxPjm8780AiwSyWAU/7BWRg6VpT7oXA+/QDi/8PqaZIqxUPRb1KO9b8YqoNq
	 A6ajDurU9RfA1puCHEmAIKbA1POnBLR/LofnN+Em90+oy8lT1m1lXWueiCcufUbdn5H88
	 1B8cNkIoktfAv4cXLZ82fsk4gI47uqyqylKr/My4ehLEO+rou0oH2SyjGqZJaiaVN90xs
	 grsjHxJ3MfDP5t6fLqjnJBRUPSqp+2qtBVM3mYxPpV8o2bueccE0rkKSM2DOk9G4vkn8S
	 PxkZZejHEj4qyV6Hshr/k3uK/27dZ/u0+aQ5e9jnM96kt+pk3aFTULUnR0dRKTbT9lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YkKJ8vovRzlJqcyjWuSv5T7og+V60QgLLie7Rpdufe8=;
	b=4+wid3ikfjqOggWSh/Govhec9ZwnG338FfkLr0JMP/tvu4BytRDIPIp/r//GVbbQom8a
	 Rd1kdNVNW/+T/2ijv8VYLktW4Y+S2Fngt2EZarLwyIiMIaIAlkDRDS2FuoyMqD+UjRnlo
	 OQS0H2iahL8e3xhvB94RIkPQxiOsBjT9lrQFM+FxajzFerYKZqnKUQWFHUiZnRGaDIIiA
	 8sw0gdN3cBPMz/VxI0foUfdMUUL+ppMuySi3clnEg8iG4LyAnQ3Czb/rkYoZp/0Cll/XS
	 uHkZBJZGLNEF/+3VaDEJ8PK6k8RBSaQUyWBOEb0mnYOnbb/DW8vwhBhZGvD3rHEfjoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8gjdCuq;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A37F606A322
	for <linux-remoteproc@vger.kernel.org>; Sun,  6 Dec 2026 18:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A37F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8gjdCuq
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so2055283eec.1
        for <linux-remoteproc@vger.kernel.org>; Sun, 06 Dec 2026 10:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581475; x=1797186275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YkKJ8vovRzlJqcyjWuSv5T7og+V60QgLLie7Rpdufe8=;
        b=y8gjdCuqN5OpCePIqxyRtFvuI5RzYWrgrC4hm6HSyXm/iphUu2eki1pkGAXg67Mns4
         lqYnAuzPxxrH/1EngJjPQ/tA7jy/lyaIK5N1NalYnkdPYrpMduGtFh6QozJj0QUyio9C
         l+v4a7kiM8lTJbL2bSjwT60pbHcC7Pq9NnYR/UAqOtp6WWaWoByP/t9tZZb+1JQoUoXM
         qvEdWbbwsRiuMLb06Djd7PCUvV3Vgv9aE1rIlFwUCo5HP3OKjqA128A2BDbNtOBzvR1h
         gX6twzT/qDwvp1yB1coCR7FYZeghKbVeal+DQE3lecfkCY/XIxDDhR0NYWLa4Xe2M/k0
         +wQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581475; x=1797186275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YkKJ8vovRzlJqcyjWuSv5T7og+V60QgLLie7Rpdufe8=;
        b=KWmbVJ3S6DX6Dnm6oLJtdrhexgJzz09tb8Eza55IEa2s+cq7N20jPqztTEhzik3FXz
         UhbM49QhEjK3KICCQnSfWhELkMvZ9hJxkhvEQ9RF3RV+nKIpSjDBLF027WsYAuBD7Im5
         jK5UIL5V7C4mI0hY4gO74qGLOVyMv8k0bSbsJ3aMCK9CPZXQQ2OE/Lb2AGih9whabOqe
         lVLoWsbMuAAixSdFqeEP9Dszx01m1PvnFlBJiaoUavnafDYN4Xxzgeid0QmuspXhAPoH
         HQRVN+UgtPH3pbVvm5XIylpUM7mG/Gx6EANDmyr6VBYgapG6WpCIZ7SsEb/G/Z7ss1iu
         x6yA==
X-Gm-Message-State: AB4q+uGvgilXYqWqs+WRiK/cUUG8nlA+n/3M+qS1eE7MawCVsFmkyeuI
	SnyuSDJaqAMg8c4WGbZQUSByN1DRBxrgNRxYLFPOKT9JfNV3kwP+u5t43l+wVw==
X-Gm-Gg: AZFdTZeHPBLa3EenhtQPfKbtNVBxEiLGCFjTP5ze4keeIOsrsAVAVSrTQG3VfLI8Vws
	frF8tL/Rhojxr7NnB1kMstreZwS30JCuVl7lNI6mqaELTp6VMtOM/Ax8KVoCChieGF1tksk7d10
	JvgqTP2sO4b1uKVbLNE3lI0bFxp/BaJg1O+ZBtrVhR3RoO7tZxHFqG1Af0jZp1KJhBHRggqYk9X
	3VIVn7HGlFt6bSSWtczbHMQ4JSIlzufQCSi9l6ZJVsbSFDvZvGdo0YHlJ4b4mPrjGeEM47qgv1a
	+voSNQViMdff7ooutbQS96F2Jy7SJYlZT/K0g0RrotwhUgPDJ6JmPLD0upgYlk2wSL73WG+H/vy
	Ar2Io/D48yNCznDMfvk5OfTzGqqdVMpBxJwTK31N7Ohe09dTgIkaJLjJTWPm8DX1vMz7v8LeikA
	3TTcUzqFViKVt6BF2b4IfQNGQ8TY/513ALO86WV49Vyttu/loio+bq99LPQsnNlTX3Z6IiXTzJc
	/CVwkbtg2jkECWjaQ2TLr7BY45Zd3VsYY+KR4jAwwSsw0SYKf6MN4Xh/61f7axoQFkk0Qf5ahrW
	zrV6o3AuNcKBtIdI7uOm9qIQpkcHF1xN+NwYkY0oYbS9Cdo=
X-Received: by 2002:a05:7301:9f11:b0:386:9a67:3be with SMTP id 5a478bee46e88-38752144578mr11233378eec.23.1796581474617;
        Sun, 06 Dec 2026 10:24:34 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:34 -0800 (PST)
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
Subject: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
Date: Sun,  6 Dec 2026 23:53:01 +0530
Message-ID: <20261206182304.105150-4-prasanth.padarthi10@gmail.com>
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

Describe the SCU and reserved DDR resources required by the AST2600
Secondary Service Processor. Keep the lab firmware layout and window
size policy out of the binding.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../remoteproc/aspeed,ast2600-ssp.yaml        | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml

diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
new file mode 100644
index 000000000000..abc9496f022e
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
@@ -0,0 +1,35 @@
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
+  The AST2600 Secondary Service Processor is a Cortex-M3 core. The
+  system control unit controls the core and configures its DDR window.
+
+properties:
+  compatible:
+    const: aspeed,ast2600-ssp
+
+  aspeed,scu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Phandle to the AST2600 system control unit.
+
+  memory-region:
+    maxItems: 1
+    description:
+      Dedicated no-map DDR reservation for firmware and data. The DDR
+      base must be aligned to 1 MiB.
+
+required:
+  - compatible
+  - aspeed,scu
+  - memory-region
+
+additionalProperties: false
-- 
2.47.3

