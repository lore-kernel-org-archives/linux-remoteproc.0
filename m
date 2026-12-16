Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392240;
	b=HiVMlJZHfDfGqsmBw0JvR2h0KMxg3hiICVZEiCeSpkVojyZc3PMaNOz4S+sgWpvB+0xu
	 i6qDate5bIUiTTb/yC7v4mEqvWSJyJ2JQzbe6uEsqKBPWQo9GGJuhpyZLmplYd6Vqcmmd
	 lQTNapbfOZLtIbYx3Hkawrtz8FmAJ2iSELaPXAYfiCuBnC2piwXx9Cw2yIVmnLHOKArzG
	 hNNQcuoTH+1uHN5yqICPxaxJqURBdDgnYgAvJQy7BPZZQuBgzPESHz59OYl7OiKesIBAE
	 WPe+eSr4Iu4Jhehfd0b5dXisLnc48qUUX6UL/FAhCWRoGGcv0T3490rz9zrRWWpoqAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ij0QQjN5YCs2BlNQ4j23VUoXasi7jqcmBH1q3Vm5lIc=;
	b=dP6gimck9+VshmTbK9PuezGk/sGdKRbypjw7TsqWmWfABibjBV3d30NjR40ZMx8p7I2V
	 lN3AaCUHJWE1hSfJ5wUKJ8t1fsLuJFFje927GwkcmCykI2TlzQPjSTKgD6tjPNJlP8IYr
	 Z0WTCJU9Ei5RMzyaRgAQkC5Prf1ejyvD5sD5cIavi0jR07zADij5gJYO5n0sqA16htpti
	 x9if1Z6vMeAz+aPKMp3eY6nEMMlsH72GvhusHh3D25IUIX8ruDjiOfiBQJwACGGvMtGkf
	 ddtJbf3iI6ydfDB1zaGAYGwdVhrRfe0wIHWcmWqQ8XTS+KmcOChBwIUthRRXRIwQJWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PvkGIhDt;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E08606A31D
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 03:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9E08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PvkGIhDt
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so890735b3a.1
        for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 19:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392239; x=1797997039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ij0QQjN5YCs2BlNQ4j23VUoXasi7jqcmBH1q3Vm5lIc=;
        b=PvkGIhDtjjS5/ky+ftK3fg+1f1I+lnwqc+OSNnO9URmUZ95zIXeDBYGDkkhE0M8aY1
         ydXc/burYF9LTMK0MM8X0b++jYTfGxCbN/8WO2YKs4+fReoGH76E9iFtSEhZn+vMR8MP
         /hjswe9IrlB4LNsUzq+zgZNW1pB6FXuVeEeUqZSIwJr/hek2FM6ad8anE/7Zcfr+zh/I
         L6aY5BqYnAAEZmXzM8I2A3Kr1TBlYIPBYtx2CvItpr/rAIWNVbmFcs3V7Jc4qZMQnhEo
         FHUl1GA+ghd/rhNZbv1MhwibETYjLdlOoUV3gmp3/VhwlC9ciGe2GbWd/20GFQ/0RL7E
         ZiiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392239; x=1797997039;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ij0QQjN5YCs2BlNQ4j23VUoXasi7jqcmBH1q3Vm5lIc=;
        b=dSWXQHmWBsUv8EbC0csCctawJZR6QIcSJdhPTavi8SNHb/WBp4BUPjZslZoZsaPtfT
         9gKPPXcTaVkBM1RIeHsmtIHQSg2XuN3iJcf+Q028GgEErAX6dXL9fAwK/kRwOmMnk8C2
         f+/38srW8e+sIxKwajCdCRx8xqzChp/2o1OuHjAd3EtKcDbqkRlNcsYFd5tSs1VK8iz7
         ZM9YtznD1DLDxEOvkAiwxUh5L5k+lneyol1SlVYpQNFsEsrzUkY2CmIY93EyTkVubc4j
         t/kEERe5z289tMEgtACzBSJO89a6jHES6reyxcmKWHqkd71hByfCdRnmmZMoF2YIbjRt
         QtJQ==
X-Forwarded-Encrypted: i=1; AL+hErHRVBLia/We+xjcAcFzu8z2UBUPyhbvMjI9qn29UBLa7mOQQEjq7gkDEqEIR7Av7bbJ3T35GTC56RTCMUVCVH/5@vger.kernel.org
X-Gm-Message-State: AB4q+uH19Ff25C9bWTCcYWBPhNp8qRKka7baQIqR4bR0ufqit5XoLIVy
	phkshafp5X7XCYaweVs3a9ma3XdEVQhkWjBkWA3wQ5vUQqKHqpVvrSxo
X-Gm-Gg: AZFdTZfct5LlBhd6DvBNaMmFhMnRkQQoYcTpnXZ1QKYzMzQmsM2aaLdGsa2tSCIOxun
	GSPZHqeZ4dfKJ1Cv0zi0zBXPC0jO/yp9IjDo56W4nMcjTYkHVNu4tfTs8433BqdM4dTA8bl0sT0
	Q7umVGXu6nThvK3+4m8CD0zOWwS+Y7zjv/ev5em52bQlCZsuEFFXdp8fP27pxZsSQQHpu4YcRdB
	ZjpxNweDZvWa97nEWOW5WsjA4eO4QyKsLQSjuCVScIIacUITHsyboh95yxos8PMfHrl71GdWn++
	GGKSCz26uRrglCdlRKWJshRNfp5IdwDc0MJA0vrzC80oUPfPRogCwpibkj8JLCxDPeno/gTMlZV
	s5q5P+fAjd01mEKRIeQb+IhNcNWWidWmfh5lVXEjqlg2Tgih1rquYtmgx2ahNRAF0QsEU6X8uzQ
	Bisc/OXTIVcxc5ZBWEQnrGxmyDETALDc00SJZaAE7nZA8v8RfEZSveh3o2Noum7wOQbxb8khoJs
	HlO4EAYdM4dvpSCMfy/F7mfRf1uXbYBJ24SEAJIdEjIITtdPDth/ZA9TS8B+366RkB/s+DOSN8G
	Gw811HzxVLtIx+A7UyAPwsm7qysFFYb02/N1L4hU79Pef77i/KRlRcAe97dQ8GUa2mNs
X-Received: by 2002:a17:90b:4a4c:b0:3b9:4665:f82d with SMTP id 98e67ed59e1d1-3b94c73a06dmr635089a91.7.1797392239168;
        Tue, 15 Dec 2026 19:37:19 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm3671472b3a.39.2026.12.15.19.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:37:18 -0800 (PST)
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
Subject: [RFC PATCH v2 0/3] remoteproc: Add ASPEED AST2600 SSP support
Date: Wed, 16 Dec 2026 09:06:56 +0530
Message-ID: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The AST2600 includes an on-chip Cortex-M3 Secondary Service Processor
(SSP) that can run fault-isolated OpenBMC offload workloads alongside
the Cortex-A7. This RFC series introduces the Devicetree binding,
remoteproc driver, and disabled-by-default aspeed-g6.dtsi nodes for
the SSP.

The SWVIC mailbox controller has been split out and submitted
separately as [PATCH v1 0/2] ("ASPEED AST2600 SWVIC mailbox support"),
which this series builds on.

This series remains RFC because firmware loading and start are still
gated pending two hardware clarifications from ASPEED:
1. When stopping or reloading an active SSP via SCUA00 (asserting CM3
   reset / clearing enable), is a bounded settling delay (such as 1 ms)
   sufficient to guarantee in-flight SSP DDR transactions have completed
   or been canceled before Linux overwrites the DDR window, or is there
   a status bit to poll?
2. Does the SSP have a separate SCU clock gate that Linux should manage
   via the clock framework, or is SCUA00 sufficient? (ast2600-clock.h
   currently exports no SSP-specific clock or reset IDs.)

Changes since RFC v1:
- Split the SWVIC mailbox binding and driver into a separate non-RFC
  series.
- Reordered standard properties before aspeed,scu and added a complete
  example to aspeed,ast2600-ssp.yaml.
- Cleaned up driver headers, Kconfig wording, and probe validation.

Validation (Linux 7.4-rc6 base):
- ARM and ARM64 COMPILE_TEST driver-object builds passed with W=1.
- aspeed,ast2600-ssp.yaml and its compiled example passed dt_binding_check.
- scripts/checkpatch.pl --strict reported zero errors.
- A prior lab build on an ASRock Rack B650D4U (AST2600 A3) verified ELF
  boot and bidirectional SWVIC doorbells using a cooperative-stop test
  firmware.

AI assistance was used for driver revisions and patch text. Hardware
tests were run by the submitter.

Prasanth Kumar Padarthi (3):
  dt-bindings: remoteproc: Add ASPEED AST2600 SSP
  remoteproc: Add ASPEED AST2600 SSP driver
  ARM: dts: aspeed-g6: Add SWVIC and SSP nodes

 .../remoteproc/aspeed,ast2600-ssp.yaml        | 114 ++++++++++++++
 arch/arm/boot/dts/aspeed/aspeed-g6.dtsi       |  29 ++++
 drivers/remoteproc/Kconfig                    |  14 ++
 drivers/remoteproc/Makefile                   |   1 +
 drivers/remoteproc/aspeed_ast2600_ssp.c       | 146 ++++++++++++++++++
 5 files changed, 304 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp.c


base-commit: 4083b4f1d813b8bf9ab46f41b85459b90a0e827d
-- 
2.47.3

