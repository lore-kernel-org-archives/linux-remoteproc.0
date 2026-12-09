Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854067;
	b=WDetBoVoyAIu4JaR9g7D6pb/u187v8xSU3pEmEuwbAlGEDjyQdpSath474+Pat0QmXNJ
	 7wxKQkVBZe3VXbwWRnv9yXsPWgLMeI0gx3i3rb4li2CbYM+O25SflEq7kFu+AJFG1zTnR
	 nMzjl3ITHquGjaEC07WDxLlua4lcZku90EofmwhFGyOainkgKAv2kOLmnSJyd0ZGpUen+
	 Islgh54Tsx58kmTRYpAJL7bNELTXjrQbr+n/O/nnkk0bRov/3LSyDGel80gEaMOvyF8qC
	 uKUrnlyHeOR7sGApw77+D/d8yLseZB3IDSlg+y1gChi43eBDdYt8keBy0cWqPoW/0Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kEHs053YBGLFR37f3TL6K1zD8A8gvZQsoYNKsaN+bbM=;
	b=G/NAsIlrvlwHji+KshPorgN4Pun5gTef2ol3njd7CnEEo+QGdKBnb86FF0fsFgLP2vHh
	 br3RzLfMAS9cjkExqBQVX1GIJbHdFd3wyDpT3WD3jTOlDuiS31gp2P851j5P2HfwJZvwu
	 xJ4JP5VhX75w5dpl6h0QtkOxvXcc6/OMUc/FFC8DE3312a1ZBrHrTLkjDbYas/OIDwqKB
	 JNbqOVGHp6TNmcMNSFtJbBi3ZzdvfEmDLmilWk7/XbhnwLUWfR6I5cL/r3kg7wVj7EIan
	 hl+Cxp1DYLFOrdbWND2tozFH+q6m+TsXBKHp9UTUfMyWNtg3RVALa9L3npobpKUlFBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eF36rYME;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85383606A32E
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 22:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85383606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eF36rYME
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c559930c761so3138366b.2
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 14:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854066; x=1797458866; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kEHs053YBGLFR37f3TL6K1zD8A8gvZQsoYNKsaN+bbM=;
        b=eF36rYMEoO0GeXJyGSA+3RyGEJrW2WdFBZR4xk47/VzUq6BCgTy5grL8Ipp0+4IbDM
         QVlAFGtivSB26aRlTTVNEC64dfg+TSvd0BeDLFui+E3wVKZ3PR4i4Ty+DHRh5iUq/MAv
         ZAKJQNFitAPwNQD8T7YLtPZDeq2m3huOG5z1Xkha95zMRxG2Y0iVDNl/ladTk3Z8vGfZ
         lWqn9qbNCb71tP1NaSJzX7VBC7HL+36lq51+7TJDl0pO472YV6EZatVa3Kl0BAX7eXKN
         2CVS6R7w+LiwZnLnxObzOh77Hm8xWCY5Mp0XPzpT4j/bs/jP4eH0UIBvF9U9wJuPAXhX
         lkzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854066; x=1797458866;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kEHs053YBGLFR37f3TL6K1zD8A8gvZQsoYNKsaN+bbM=;
        b=EnnV0Uvucqi+emDAcQA7x6iFJf4JXm+nuFSZQxRvgTGM3udN/TqaPFL80bqau3OnkH
         PsGO5qK7UfvnjHj7wNjthQEQrVkq1ot7xyQBdw4yzKbki2rV7zkq83iQpRRqOzQ2c/0t
         Yl/RWBQACwfPPdTn/Ph8G1sWZwJ0WMZhSRDcMHXkXOxObceTq43e+h6qwnuAafMVECXI
         frXhY5AxeobrVMr3MM1EnPZ8iHWa6FTsnYBHJ/UfEHmjWq3+UAPE3Bphf27fetx7WnM6
         1Zx05p3bJYeIVIXmwbicy2Y6q6Ua17pbBdvu8DtTg6tCXoluqeyjp0rxqdft4PRz4VsI
         Nb0Q==
X-Forwarded-Encrypted: i=1; AL+hErGDObVNel64XQmYnoFlml/ZY9zX9Nl8tpC5VWNq2pgDDiXmYW08FVfy8wIpGoqWQXU2kpbhbZgHS2Vf21pcwMd5@vger.kernel.org
X-Gm-Message-State: AB4q+uESANivzUC0UkhQtuTpEud4UHNk/Hr+yOaMSA5NtYvR9NRtkBmD
	WUXBRJ62KXZ4594e2IbXT/njmykM9eBCc8RpAztfGg++xApZi/HxRiqL
X-Gm-Gg: AZFdTZfmxZJnynUnhBBhrwVPds9/6RRQkB87o4Mf/hw9pXeN8VRNdmW04Kqoslzbs7s
	nuOvv/IOzFWepwhRdOeyBZDZd9tTE4ykwHMyWozGD3Wzezb/GbXTHeuoSxrj6yqrXtRx6j8qhSZ
	G1QceGssg1WmqTWThqgGAw6fdBPJXWiL9G/6Tt7yASuJv7rnhTuRlmQFll5k/jsdCU6XG7qwsO/
	3S6raygwSWCy3mMe/V4jmfguAFp8PlNPDiMfzfq84PwMTH79VkbiO/neGyuy7BtfmzJGrEycg+e
	8UUTPYJEHT42O+5oMJ+0ZjrpeuhzOEeXdPkekHAD21+HhCxyPnO6rQRiXfey1XSQllyNNwmJTzR
	n9Lzg3pBeEu/utXvxWgWTQ8fIzgQhGpxK3j2tEeoO+lzsdvZEeMyp1+Jcokq8qsgBVHDOc8SCje
	NBoltg7tPucx73/KbduD8A1hWP7tNI8vW5jXrP1iOXVw5AF5RD0HeFeHe2p1KIOUqrOaQfddxz9
	SPOzgCGK+a3/bC6Bnnn5BbjZ8vGrDS3Dqt4kF3jA/ms5020Yi3tUvW/1rEIH4dZ2VINSMHcSuEv
	qVLslbNPkly67OqVUFpuPKja0LlP1j1hqycsTETyfSU=
X-Received: by 2002:a17:906:55d1:b0:c55:8c17:3781 with SMTP id a640c23a62f3a-c5595a976d3mr248543666b.2.1796854065774;
        Wed, 09 Dec 2026 14:07:45 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:45 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:37 +0200
Subject: [PATCH v3 2/7] arm64: dts: qcom: sc7180: Mark ADSP as non-secure
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-2-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org, 
 Vitalii Skorkin <nikroksm@mail.ru>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroksm@mail.ru>

Mark SC7180 as non-secure so user can run arbitrary programs in
non-secure contexts on it.

Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index edb5575976c6..81aa0edf9dd2 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -4026,6 +4026,7 @@ fastrpc {
 					compatible = "qcom,fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "adsp";
+					qcom,non-secure-domain;
 					#address-cells = <1>;
 					#size-cells = <0>;
 

-- 
2.56.1

