Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581496;
	b=WM6H8ldOh1tIcCKhNm8NLyKkgnQfd72lhtiFsf37htNeMkmnuuHO4lUGj8yCkp1HajPH
	 rWbJu+0zLmEmLLi6JKX9q/ShCdVUeFcgxybwqTVUjSa85yyhWeRlaS6sTXVfRob5jNMvo
	 gdhqPPZs0+sv59uwAeEk4oyU5Uia50f/+wjcFIFUCg9KpkLCr7nBePrN0tXoIhQk8lDv1
	 C/5WDqrkMftnB8D5/Db5E9oLF6A6hltAkBnpFPY9f8ArtIU15Xzw0ww8OPNNGZbW31Wvi
	 zgHllSJ5GWTCDAop1eP6ZmWXOU+w/YqfoTQ+FZGLPdzKi9wNml+wElmTykkjF50TS+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b1qCBNpPrF96AVUvtYxlcpCaDnSRQF9zaJvf4DR4msg=;
	b=p6pJim5tYHrzM5pZzSjz0Pk2+3pswcgsn8aA50ZiiTb+saiHMU/xmvhr8MuyyMt6tyxQ
	 MgBzYbisvhW9jbypg2buG2R/xx8mLu7UmU3UcDDkjTMABWAWOpUOB0cSgu6k9e0lvBsNi
	 rUIjIcff6hl2RGanu3elzL+Zs9K1TdOLscxFsEL6sFLtPuepKAUzKJ9YokFnDzlysvZFU
	 HYhB92UD6Eu4fELca4ys5hHd2DJGkfAJXx+k0wLwdP+a1V3uBNpKDw79gVzMyhwo1gIEB
	 I46Vgn3loNFaeXUfuQXEyVlj+oQ58IROUD8pEiZYGAnK9WBEcGYaREU+vfPSBuqkXgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNK5Y7hx;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8C0606A321
	for <linux-remoteproc@vger.kernel.org>; Sun,  6 Dec 2026 18:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C8C0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNK5Y7hx
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386bd881d39so4693054eec.1
        for <linux-remoteproc@vger.kernel.org>; Sun, 06 Dec 2026 10:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581495; x=1797186295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b1qCBNpPrF96AVUvtYxlcpCaDnSRQF9zaJvf4DR4msg=;
        b=SNK5Y7hxpzg6dBAOgD3C/NU6LVZpbS34Rwr7fbnjs/f7OIOipBEKTS/8tal3Egit79
         TTiDTcifCQhiJYT7nUspKEzJBCWY7WNXrN6yID0Fy0eyp9Nif1iAADp0oNFpCX1cDLBN
         82CSd2TcUWb6Stc1p5TwwPVVQIMhoxOkFwve9fzqPxsh4g6azlVa+eRVJga6fflXC6Qj
         DBhGTpKEZTpXuIvfJD/gnofPtxwpvrYG/x0bclZStHPejR6BkyifovK/euZD7vPmKuVf
         5xJb3cpfd4Uj8y3ZoqS10zpZY5Ao7nzkwCWfI0kSGbJjLOW2sqyIDgrljT/JPcFPoVk7
         YoSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581495; x=1797186295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b1qCBNpPrF96AVUvtYxlcpCaDnSRQF9zaJvf4DR4msg=;
        b=PFihza7U0/McGguwMZS4FpkRluApaM1rgMO4GEN6xybkigiXuiuPUYMBbccFcAqawa
         1DvWJQRIFJwmY8Buef9mIXZ9wzYHNDUvqkVSd3lSg+QahIeUipMSikTgS6G7AkwlLyR+
         T+F5byo0FOhL+dL1YC10p8Cndo8/hMQdsjAD7qYiC0eeDMaqbZvpTa+9qg/ah3woGcVk
         40teMXFyx+k5TyEgPisQBZCIOkXd5YEpVXK5DVPPrt3Jr3FQ7D+TXn2bfLZ9VFDXE7r4
         SUK+2KTD0VNb2cZHAq0GP3PI++OV0fGdKpVmjOl5WvUs+/h9PCBBinfmPSzHZXZmxOO9
         +ArQ==
X-Gm-Message-State: AB4q+uGCXhI75+w0FshvT380FGn3Wah7pw0aGiLuEx6WMzWkDMHBgh38
	9BVXRkzhrHZ44+rDmm2M5TLM2MxQjj9ZghgS2gxmRUF6jqq9ItyCtLgL4l4pgQ==
X-Gm-Gg: AZFdTZf2FlCG/7jn/AIF36wrlDrIHAmxcerdJomGKlcOmtzXp5Gd8DkqJSEWnmEdRa4
	JkDtlEqQva6GKVmuxZhkxd1eMaI1YfiztpPFE9fwgWqzzg+YyhLkBARChw56eiGJztO6NLGrN6b
	Nnostw2A9XJZ+T93Vjsix1LaTzbBmOegfLtztuozNiKfDXVY7Ltn6sAqKR8ABMcZeYkBCln59i8
	pHK74jpL9flbkOkawigjFY+qvJaPqoTdr7lEx9O7gxz3ODWFxYR5oozc3avQNzC1BeBpkZk/PTe
	hRAGL8/YMwLph6FzaxStWcDCRn3IzIjaj6cPPcgSxdRpU1v9RzF3BpKXi5IU+aqLFPurxCwk8fC
	oRgUXf0DAe3AfSR6bIwWc+J66PsKMnlPTneCadz0CnBKLxkQgSfxvoR44UdVj0eM0fNeBpBRu1r
	bkEGqDs35zcc6DMAEatpcjcWfnioCtzN9hb2UOQLWLQ5sHAm7kk+rONUq/m4MCslNko2YUqImXB
	GHjIghJQUO5Ck8/AS8DDHTVqEsm7snV78AWBMG/mQ3W0LHx8FEBcc5NBkFVcKwNHYxXZ1dcfqOL
	GSXx+OvjNVv0dGxAqNO17JlE+KLf9b8OTDsG4MWhdITzEMg=
X-Received: by 2002:a05:693c:8843:b0:381:c532:3d88 with SMTP id 5a478bee46e88-3875212ff71mr9425800eec.23.1796581494501;
        Sun, 06 Dec 2026 10:24:54 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:54 -0800 (PST)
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
Subject: [RFC PATCH v1 6/6] ARM: dts: aspeed: Add opt-in B650D4U SSP lab DTB
Date: Sun,  6 Dec 2026 23:53:04 +0530
Message-ID: <20261206182304.105150-7-prasanth.padarthi10@gmail.com>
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

Add an explicitly built lab DTB with a dynamic, no-map SSP DDR
reservation. Keep the search window below the CMA ranges observed on
the B650D4U and let memblock select an available base.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../aspeed-bmc-asrock-b650d4u-ssp-lab.dts     | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts
new file mode 100644
index 000000000000..c4f96953fa3f
--- /dev/null
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts
@@ -0,0 +1,26 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "aspeed-bmc-asrock-b650d4u.dts"
+
+/ {
+	model = "ASRock Rack B650D4U BMC (SSP lab)";
+
+	reserved-memory {
+		ssp_memory: ssp-memory {
+			/*
+			 * SDK window size and alignment. Keep the allocation
+			 * below the live board's video and graphics CMA pools.
+			 */
+			size = <0x02000000>;
+			alignment = <0x01000000>;
+			alloc-ranges = <0x80000000 0x1c000000>;
+			no-map;
+		};
+	};
+
+	secondary-service-processor {
+		compatible = "aspeed,ast2600-ssp";
+		aspeed,scu = <&syscon>;
+		memory-region = <&ssp_memory>;
+	};
+};
-- 
2.47.3

