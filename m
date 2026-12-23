Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014865;
	b=UYtepWl0h96B6RCnHwt87JYfEkEUVmYuKYdYzyKbynSRY+oDqNFN1f35uZw9mrjqwW8c
	 kK0+v+B+rtL/YC4wgU073DG/QyPeIJSMFrWAIr0FFuNdEzOdHQwx4sDNCTg0blxajhAHu
	 7dObeLizNMKrYCjYfYQAPYuJ3D083/rx60F0dUfnJRmhVS/NlzVtCRLSEfW9GSXiwvwnO
	 qZdS3ivKn3WoJCl1H9d6Cpd/P4f9P9TRvaNTLGqW6wLi7eKCogxLSOSI11T9nO9exc6YH
	 lgXLQjoq1JyIGpRoNm1xYbejeeidozHM0zxl6a/v8Vohe060n8c+bKyezty7REkaNhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014865;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yUiMCc5EUvF//14AzBeajekvd6POJsv719l84vAj0n0=;
	b=XksSAftGl/wrmg6DRDqEqDQsh875g6kvOtITzvBDV0TMp7pBgg6bR7aeleLrumixzYHv
	 86WnwUIchjtSomfMweJj+UyyLo3+43Er1sCc122A09pErz2kdPUAZrOv+yoo98fWT6FzW
	 PF4n7RsU894s5WhvUOJKJae7+Umr7hGNGqvEHlT8RTAJLn59cixx3YJXiEGsoFbWnyY13
	 qOCk86BS85v1yOgyEfGMoq5zgBq1rBFIWYi53IAnojToJSOG0pqtKbIoCcz5gcWSa46vd
	 P83cO2dcmI9MyE19jPApILSzB+TMCs6mPnPzW1Z/o4PqgaYtJAYJ4iZRMYXSYK4snuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBooIeDR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 739EE606A31A;
	Wed, 23 Dec 2026 08:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBooIeDR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 749DB1F000D9;
	Wed, 23 Dec 2026 08:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798014865;
	bh=yUiMCc5EUvF//14AzBeajekvd6POJsv719l84vAj0n0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lBooIeDRT9iyMSL4d60VJp38PAW52g27U44WEePMs9U3dgnfoeC47utS16GwRspLO
	 vgSn4uMsU8+q5t+tgsfBLjY7fVu3S7ouaHqidlkO8BjNUvfkAGLmnkGZC6Z2oD0KkK
	 RhO2ZLH9VXhJLTEqKfrCbivfSv+mtru2MoMPKwiEjK8Bnq7SuoGRELFJCEezItcySA
	 T3gtxLnL6/aAyuuTnqlwJBG3iqJc5XxlEVoJw1pYSCdptXdorAOD7QA81TTI6z7bP+
	 Aicw1L7cGK9TDApgHhQjBdxxps0PmMcJktUkM9Cnydoxm3Q4TZ4PSeclSsL2JZYK3r
	 RSPvycdTaJMkA==
Date: Wed, 23 Dec 2026 09:34:21 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexandru Gagniuc <mr.nuke.me@gmail.com>, linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] dt-bindings: remoteproc: qcom,ipq8074-wcss-pil:
 convert to DT schema
Message-ID: <20261223-noisy-shoebill-of-witchcraft-acce4c@quoll>
References: <20261223010715.2061076-1-julius@bairaktaris.de>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261223010715.2061076-1-julius@bairaktaris.de>

On Wed, Dec 23, 2026 at 02:07:15AM +0100, Julius Bairaktaris wrote:
> +  qcom,smem-state-names:
> +    minItems: 1
> +    maxItems: 2
> +    description:
> +      Names of the states used by the AP to signal the remote processor
> +
> +  glink-edge:
> +    $ref: /schemas/remoteproc/qcom,glink-edge.yaml#
> +    description:
> +      Qualcomm G-Link subnode which represents communication edge, channels
> +      and devices related to the Modem.
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - interrupts-extended

This is wrong - should be interrupts.

Please address entire feedback from Sashiko.

Best regards,
Krzysztof

