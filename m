Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854071;
	b=fKP5UcgvicFN0TXzGhnQa+fr/2ULsQlz0wLwZ5L84s5BuRLbvQder40o4IQtmqZSS8ja
	 tx2IneMRVbdpnU71GpOgrupqN61IG1q3tNEPWnpid7mXsZirCPbfc94+IZb7sOTrKiEiJ
	 V9vd2rWqnWFEehGFIA4uQPo0VTycVP4B4B0zeQdbgTOHlZOImTYRRG70OpYUbzJWu8OFc
	 j9YpYsGBqeVnG8oqYuBOfFPu3gyUD48nOeOrR0Ppdv0Dq6UWT/1Y3Bv9kRyy4h89cal6E
	 12R/k3I6Yf0EEjbEM1QIiqrhkneMjLv3TA+Ls4KexhFxGK5+EcQ1yIejMoWS24L+aQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/ZenLyt7faLB0pVkorOlbIOogk2D1pWrNPOTtSF17lE=;
	b=n+iEY8qWkKk+OZlaikLJSEusMkijyqTRi7O5Ga93jwJC3/ZyEvPppYLmp81tzuwXook5
	 7Tb2UCaAdwrXnmAH89EKm19iItjNo2sHdpMcNjqfk8iNIvW1e/ucCy0WCeEQ6OwqJEE1q
	 rlNu4PvStMIc+P9y0ohokEfSN4mvb+ZF1bwP9kkkzBFYRKtV2Pp2uUdVXYecHqz5PlQru
	 Asjaey8tNjBiBGawqgfhQnHusgcXGmLEtQBrbX0H0hRzbX1u3qxsv2jXqv5LbsnNx0xoq
	 xEhBX5Bu0EQy1auGnriFdeN7HzfKLNm0uwEz7MPVIgcWZ9f45KxUaenQc5/57UfC/cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXVZOdZX;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE4D7606A327
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 22:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE4D7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXVZOdZX
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5198302d38so222946066b.0
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 14:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854069; x=1797458869; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ZenLyt7faLB0pVkorOlbIOogk2D1pWrNPOTtSF17lE=;
        b=NXVZOdZXogVOqw6/f+N0BmXQApBtkHFHAdyoTbfer+3+isAklxRYfCUuHsyj1OaVKp
         Tp/3GSgBZ9OaadpDw1w/kxfZkxhd3ZW0sipN3MrwSleugk7X1QBQuW3zpdywjuksjTsL
         /c51RXTm9gyk97mA11w0Zbd+/5H6mQK1SWskrb+9QDW/zVLqrup2qUZsHLaJJl8fRWrd
         cZ0oM3ZNGIQkLwI9+W8e+ZftPZQllDnNJx5wRPnMOidHNp4L4tK3SvJ83wCWpXnNgWzy
         jwsc4hN+HRt46TR4+7fqD/0DPeqh7HsZKbgUC/dsfbAY+23w6MYtvE9w5F85gJ5drgwN
         Hs3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854069; x=1797458869;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ZenLyt7faLB0pVkorOlbIOogk2D1pWrNPOTtSF17lE=;
        b=Nb/M1fzyvg8QJOR3uSdOgHYxfs71HiWKmYxoDCzxy4htUajhLHo8cDTZznkWBePHHe
         B0K67Ka06C8okN816zItKIxUJsDhj7/35TEXYf4d9DjoDAj8IGq5pCuhzeWiimHsIFZk
         lnHG8vhw5TUTOwh5UgP/Dr3xDlwT7ZpBDgOxKGyl9LDHmdtuE8zwnzoS+OXPwMh3snay
         K00AQBMHZBFXaNGE4+5nqFM3dIv124P6zbQ5zkteOV+mGvXMYr10rGICYozAzuhpVT6o
         JwPc4rOIz9R13jijMCYQlJkIUPvtPN6z1D+MjzII3hMHpaURf/IbcTxkyCBwmZ5qIXa9
         200Q==
X-Forwarded-Encrypted: i=1; AL+hErElUyxaPfC/Nn0jScNKjwF0ahswwNavtHzCFin1913gJjarUWMRsdfSarVddJVXMTn3AOJMrlFyXObtYYK4s6Ii@vger.kernel.org
X-Gm-Message-State: AB4q+uGUBFeOgsGWVD7OoqIL2QJzxD6qJZfPX5FBBfeT2DAV2572lThK
	qFv7wWGrUypCOMZVvj/2PU+n7GY8tC2jiKvLZP3atsuHOY84xuHwQWsq
X-Gm-Gg: AZFdTZdahdG+rqS7a0JQmtVM9xjn6yqbKI8e/xoo7MTjqUcqjq8low6VNttIsigXhhz
	BP0qWfGDf1FlES9U8/T0xu3NavYxnXKXWyzZsjkKFtw29JEfe6FGel5Vo8pCtwZuvD4QGmSmRQC
	YGw9rc1D+A23xUuIEhBITsRB+JFAH4HwLxDTL8XZZp1pRTPvqaMiomEmQAE78EbAl2f/Fyz0OY3
	34K9PW+/Li4afAygvzVZClXc5dwxqAO3Ci/N6HjrptnEQ1SwDPJankByxgz+l3mbMsQtoreIKxE
	ebD55Rohq4/xdPQHdwZxyD6LCMhp785XNDD1e6kQumWslnyfcXD3BwBmYVJpB9yAVt5ypSUsdrM
	/XzQgKzvYdqkbSyIJ2qcB/cZGs1iTno/156W0bM6FMWP8LieP6crZ8/JN/gmEu6tGwV038/2nEs
	sy+AOM1V/Fjw6RLpn0jAVRMVC9MJPlvUB/BXXzeCneRZ/BILy6J+bza48dEWMnMUYHyHysc4rWQ
	FzzArCiyXYPhVhYF90vPjqyEBCFRUdmEpOsLejIXiMUPkKhQNfhmRPXkiUAs19+tbJzdClRSDbQ
	l1vBl5TBnhCyOZwlThu1fSdlECFSHO8KhZWZtATV3yDGB8va+U5Ex6xSMEW8M798
X-Received: by 2002:a17:906:1710:b0:c51:b3bf:14da with SMTP id a640c23a62f3a-c5596606a44mr257736966b.39.1796854069344;
        Wed, 09 Dec 2026 14:07:49 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:49 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:39 +0200
Subject: [PATCH v3 4/7] soc: qcom: pd-mapper: Add SM7125 support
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-4-1362e367ffa3@gmail.com>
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
 Vitalii Skorkin <nikroksm@mail.ru>, 
 Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroksm@mail.ru>

SM7125 uses the same protection domains as SC7180. Add it to the list of
supported platforms.

Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 7abf830423dc..3733d1244833 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -686,6 +686,7 @@ static const struct of_device_id qcom_pdm_domains[] __maybe_unused = {
 	{ .compatible = "qcom,sm6115", .data = sm6115_domains, },
 	{ .compatible = "qcom,sm6125", .data = sm6115_domains, },
 	{ .compatible = "qcom,sm6350", .data = sm6350_domains, },
+	{ .compatible = "qcom,sm7125", .data = sc7180_domains, },
 	{ .compatible = "qcom,sm7150", .data = sm7150_domains, },
 	{ .compatible = "qcom,sm7225", .data = sm6350_domains, },
 	{ .compatible = "qcom,sm7325", .data = sc7280_domains, },

-- 
2.56.1

